import uuid

from fastapi import APIRouter, Depends, HTTPException, Response, status

from .. import db
from ..deps import get_current_user, get_optional_user

router = APIRouter(tags=["courses"])


@router.get("/courses")
def list_courses():
    with db.connection() as conn:
        return conn.execute(
            "SELECT c.id, c.slug, c.title_ar, c.title_en, c.description_ar, c.description_en, "
            "c.level, c.category, c.position, "
            "count(l.id)::int AS lesson_count, COALESCE(sum(l.duration_min), 0)::int AS total_minutes "
            "FROM courses c LEFT JOIN lessons l ON l.course_id = c.id "
            "WHERE c.is_published GROUP BY c.id ORDER BY c.position"
        ).fetchall()


@router.get("/courses/{slug}")
def course_detail(slug: str, user: dict | None = Depends(get_optional_user)):
    with db.connection() as conn:
        course = conn.execute(
            "SELECT id, slug, title_ar, title_en, description_ar, description_en, level, category "
            "FROM courses WHERE slug = %s AND is_published", (slug,)
        ).fetchone()
        if course is None:
            raise HTTPException(status.HTTP_404_NOT_FOUND, "الدورة غير موجودة")
        user_id = user["id"] if user else None
        lessons = conn.execute(
            "SELECT l.id, l.slug, l.title_ar, l.title_en, l.duration_min, l.position, "
            "(lp.lesson_id IS NOT NULL) AS completed "
            "FROM lessons l LEFT JOIN lesson_progress lp ON lp.lesson_id = l.id AND lp.user_id = %s "
            "WHERE l.course_id = %s ORDER BY l.position",
            (user_id, course["id"]),
        ).fetchall()
        enrolled = False
        certificate = None
        if user_id:
            enrolled = conn.execute("SELECT 1 FROM enrollments WHERE user_id = %s AND course_id = %s",
                                    (user_id, course["id"])).fetchone() is not None
            certificate = conn.execute(
                "SELECT verification_code, issued_at FROM certificates WHERE user_id = %s AND course_id = %s",
                (user_id, course["id"])).fetchone()
        return {**course, "lessons": lessons, "enrolled": enrolled, "certificate": certificate}


@router.get("/courses/{slug}/lessons/{lesson_slug}")
def lesson_detail(slug: str, lesson_slug: str, user: dict | None = Depends(get_optional_user)):
    with db.connection() as conn:
        lesson = conn.execute(
            "SELECT l.id, l.slug, l.title_ar, l.title_en, l.body_md, l.duration_min, l.position, "
            "l.course_id, c.slug AS course_slug, c.title_ar AS course_title_ar "
            "FROM lessons l JOIN courses c ON c.id = l.course_id "
            "WHERE c.slug = %s AND l.slug = %s AND c.is_published", (slug, lesson_slug)
        ).fetchone()
        if lesson is None:
            raise HTTPException(status.HTTP_404_NOT_FOUND, "الدرس غير موجود")
        terms = conn.execute(
            "SELECT g.term_en, g.term_ar, g.definition_ar FROM lesson_terms lt "
            "JOIN glossary_terms g ON g.id = lt.term_id WHERE lt.lesson_id = %s ORDER BY g.term_en",
            (lesson["id"],)).fetchall()
        quiz = conn.execute(
            "SELECT qz.id, qz.pass_score_pct, (SELECT count(*) FROM questions q WHERE q.quiz_id = qz.id)::int "
            "AS question_count FROM quizzes qz WHERE qz.lesson_id = %s", (lesson["id"],)).fetchone()
        siblings = conn.execute(
            "SELECT slug, position FROM lessons WHERE course_id = %s ORDER BY position",
            (lesson["course_id"],)).fetchall()
        slugs = [s["slug"] for s in siblings]
        idx = slugs.index(lesson["slug"])
        completed = False
        if user:
            completed = conn.execute("SELECT 1 FROM lesson_progress WHERE user_id = %s AND lesson_id = %s",
                                     (user["id"], lesson["id"])).fetchone() is not None
        result = {k: lesson[k] for k in ("id", "slug", "title_ar", "title_en", "body_md", "duration_min",
                                         "position", "course_slug", "course_title_ar")}
        result.update({
            "terms": terms,
            "quiz": quiz,
            "completed": completed,
            "prev_slug": slugs[idx - 1] if idx > 0 else None,
            "next_slug": slugs[idx + 1] if idx < len(slugs) - 1 else None,
        })
        return result


@router.post("/courses/{slug}/enroll", status_code=status.HTTP_204_NO_CONTENT)
def enroll(slug: str, user: dict = Depends(get_current_user)):
    with db.connection() as conn:
        course = conn.execute("SELECT id FROM courses WHERE slug = %s AND is_published", (slug,)).fetchone()
        if course is None:
            raise HTTPException(status.HTTP_404_NOT_FOUND, "الدورة غير موجودة")
        conn.execute("INSERT INTO enrollments (user_id, course_id) VALUES (%s, %s) "
                     "ON CONFLICT (user_id, course_id) DO NOTHING", (user["id"], course["id"]))
    return Response(status_code=status.HTTP_204_NO_CONTENT)
