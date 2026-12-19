import secrets
import uuid

from fastapi import APIRouter, Depends, HTTPException, Response, status

from .. import db
from ..deps import get_current_user
from ..schemas import AttemptIn

router = APIRouter(tags=["progress"])


def _ensure_enrolled(conn, user_id, course_id) -> None:
    conn.execute("INSERT INTO enrollments (user_id, course_id) VALUES (%s, %s) "
                 "ON CONFLICT (user_id, course_id) DO NOTHING", (user_id, course_id))


def evaluate_course_completion(conn, user_id, course_id) -> dict | None:
    """إن أكمل المستخدم كل دروس الدورة ونجح في كل اختباراتها: يسجّل الإتمام ويُصدر شهادة إتمام.
    يعيد بيانات الشهادة (مع new=True عند إصدارها الآن) أو None."""
    stats = conn.execute(
        "SELECT "
        "(SELECT count(*) FROM lessons WHERE course_id = %(c)s) AS total_lessons, "
        "(SELECT count(*) FROM lesson_progress lp JOIN lessons l ON l.id = lp.lesson_id "
        "   WHERE lp.user_id = %(u)s AND l.course_id = %(c)s) AS done_lessons, "
        "(SELECT count(*) FROM quizzes qz JOIN lessons l ON l.id = qz.lesson_id WHERE l.course_id = %(c)s) AS total_quizzes, "
        "(SELECT count(DISTINCT qa.quiz_id) FROM quiz_attempts qa JOIN quizzes qz ON qz.id = qa.quiz_id "
        "   JOIN lessons l ON l.id = qz.lesson_id WHERE qa.user_id = %(u)s AND qa.passed AND l.course_id = %(c)s) AS passed_quizzes",
        {"u": user_id, "c": course_id},
    ).fetchone()
    complete = (stats["total_lessons"] > 0 and stats["done_lessons"] == stats["total_lessons"]
                and stats["passed_quizzes"] == stats["total_quizzes"])
    if not complete:
        return None
    conn.execute("UPDATE enrollments SET completed_at = COALESCE(completed_at, now()) "
                 "WHERE user_id = %s AND course_id = %s", (user_id, course_id))
    existing = conn.execute("SELECT verification_code, issued_at FROM certificates "
                            "WHERE user_id = %s AND course_id = %s", (user_id, course_id)).fetchone()
    if existing:
        return {**existing, "new": False}
    for _ in range(3):
        code = "-".join(secrets.token_hex(2).upper() for _ in range(4))
        row = conn.execute(
            "INSERT INTO certificates (user_id, course_id, verification_code) VALUES (%s, %s, %s) "
            "ON CONFLICT DO NOTHING RETURNING verification_code, issued_at", (user_id, course_id, code)).fetchone()
        if row:
            return {**row, "new": True}
    existing = conn.execute("SELECT verification_code, issued_at FROM certificates "
                            "WHERE user_id = %s AND course_id = %s", (user_id, course_id)).fetchone()
    return {**existing, "new": False} if existing else None


@router.post("/lessons/{lesson_id}/complete")
def complete_lesson(lesson_id: uuid.UUID, user: dict = Depends(get_current_user)):
    with db.connection() as conn:
        lesson = conn.execute("SELECT id, course_id FROM lessons WHERE id = %s", (lesson_id,)).fetchone()
        if lesson is None:
            raise HTTPException(status.HTTP_404_NOT_FOUND, "الدرس غير موجود")
        _ensure_enrolled(conn, user["id"], lesson["course_id"])
        conn.execute("INSERT INTO lesson_progress (user_id, lesson_id) VALUES (%s, %s) "
                     "ON CONFLICT (user_id, lesson_id) DO NOTHING", (user["id"], lesson["id"]))
        certificate = evaluate_course_completion(conn, user["id"], lesson["course_id"])
        return {"completed": True, "certificate": certificate}


@router.get("/lessons/{lesson_id}/quiz")
def get_quiz(lesson_id: uuid.UUID):
    """يعيد الأسئلة والخيارات دون كشف الإجابات الصحيحة."""
    with db.connection() as conn:
        quiz = conn.execute("SELECT id, pass_score_pct FROM quizzes WHERE lesson_id = %s", (lesson_id,)).fetchone()
        if quiz is None:
            raise HTTPException(status.HTTP_404_NOT_FOUND, "لا يوجد اختبار لهذا الدرس")
        rows = conn.execute(
            "SELECT q.id AS question_id, q.position AS qpos, q.prompt_ar, o.id AS option_id, o.position AS opos, o.text_ar "
            "FROM questions q JOIN answer_options o ON o.question_id = q.id WHERE q.quiz_id = %s "
            "ORDER BY q.position, o.position", (quiz["id"],)).fetchall()
    questions: dict = {}
    for r in rows:
        item = questions.setdefault(r["question_id"], {"id": r["question_id"], "position": r["qpos"],
                                                       "prompt_ar": r["prompt_ar"], "options": []})
        item["options"].append({"id": r["option_id"], "text_ar": r["text_ar"]})
    return {"quiz_id": quiz["id"], "pass_score_pct": quiz["pass_score_pct"], "questions": list(questions.values())}


def _grade(conn, quiz_id: uuid.UUID, body: AttemptIn):
    """يتحقق من الإجابات ويصحّحها دون أي حفظ. يعيد (quiz, results, score, passed)."""
    quiz = conn.execute(
        "SELECT qz.id, qz.pass_score_pct, qz.lesson_id, l.course_id FROM quizzes qz "
        "JOIN lessons l ON l.id = qz.lesson_id WHERE qz.id = %s", (quiz_id,)).fetchone()
    if quiz is None:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "الاختبار غير موجود")
    rows = conn.execute(
        "SELECT q.id AS question_id, q.explanation_ar, o.id AS option_id, o.is_correct "
        "FROM questions q JOIN answer_options o ON o.question_id = q.id WHERE q.quiz_id = %s", (quiz_id,)).fetchall()
    meta: dict = {}
    for r in rows:
        m = meta.setdefault(r["question_id"], {"options": set(), "correct": None, "explanation": r["explanation_ar"]})
        m["options"].add(r["option_id"])
        if r["is_correct"]:
            m["correct"] = r["option_id"]

    given = {a.question_id: a.option_id for a in body.answers}
    if len(given) != len(body.answers):
        raise HTTPException(status.HTTP_422_UNPROCESSABLE_ENTITY, "سؤال مكرر في الإجابات")
    if set(given) != set(meta):
        raise HTTPException(status.HTTP_422_UNPROCESSABLE_ENTITY, "يجب الإجابة عن كل أسئلة الاختبار")
    for qid, oid in given.items():
        if oid not in meta[qid]["options"]:
            raise HTTPException(status.HTTP_422_UNPROCESSABLE_ENTITY, "خيار لا يتبع السؤال")

    results = [{"question_id": qid, "option_id": oid, "is_correct": oid == meta[qid]["correct"],
                "correct_option_id": meta[qid]["correct"], "explanation_ar": meta[qid]["explanation"]}
               for qid, oid in given.items()]
    score = round(100 * sum(r["is_correct"] for r in results) / len(results))
    return quiz, results, score, score >= quiz["pass_score_pct"]


@router.post("/quizzes/{quiz_id}/check")
def check_attempt(quiz_id: uuid.UUID, body: AttemptIn):
    """للزوار: تصحيح فوري دون حفظ شيء ودون شهادة. الاختبارات أداة تعلّم وليست مراقَبة."""
    with db.connection() as conn:
        quiz, results, score, passed = _grade(conn, quiz_id, body)
    return {"score_pct": score, "passed": passed, "pass_score_pct": quiz["pass_score_pct"],
            "results": results, "saved": False}


@router.post("/quizzes/{quiz_id}/attempts")
def submit_attempt(quiz_id: uuid.UUID, body: AttemptIn, user: dict = Depends(get_current_user)):
    with db.connection() as conn:
        quiz, results, score, passed = _grade(conn, quiz_id, body)
        attempt = conn.execute(
            "INSERT INTO quiz_attempts (user_id, quiz_id, score_pct, passed) VALUES (%s, %s, %s, %s) RETURNING id",
            (user["id"], quiz_id, score, passed)).fetchone()
        for r in results:
            conn.execute("INSERT INTO quiz_attempt_answers (attempt_id, question_id, option_id, is_correct) "
                         "VALUES (%s, %s, %s, %s)", (attempt["id"], r["question_id"], r["option_id"], r["is_correct"]))

        certificate = None
        if passed:
            _ensure_enrolled(conn, user["id"], quiz["course_id"])
            conn.execute("INSERT INTO lesson_progress (user_id, lesson_id) VALUES (%s, %s) "
                         "ON CONFLICT (user_id, lesson_id) DO NOTHING", (user["id"], quiz["lesson_id"]))
            certificate = evaluate_course_completion(conn, user["id"], quiz["course_id"])
        return {"attempt_id": attempt["id"], "score_pct": score, "passed": passed,
                "pass_score_pct": quiz["pass_score_pct"], "results": results, "certificate": certificate}


@router.get("/me/progress")
def my_progress(user: dict = Depends(get_current_user)):
    with db.connection() as conn:
        return conn.execute(
            "SELECT c.id AS course_id, c.slug, c.title_ar, c.title_en, e.enrolled_at, e.completed_at, "
            "(SELECT count(*) FROM lessons l WHERE l.course_id = c.id)::int AS total_lessons, "
            "(SELECT count(*) FROM lesson_progress lp JOIN lessons l ON l.id = lp.lesson_id "
            "   WHERE lp.user_id = e.user_id AND l.course_id = c.id)::int AS completed_lessons "
            "FROM enrollments e JOIN courses c ON c.id = e.course_id WHERE e.user_id = %s "
            "ORDER BY e.enrolled_at DESC", (user["id"],)).fetchall()
