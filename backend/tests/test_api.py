"""اختبارات تكامل تعمل على PostgreSQL حقيقي (بعد تنفيذ schema.sql و seed.sql).
تُتخطى تلقائياً إن لم يُضبط DATABASE_URL.

التشغيل المحلي:
    docker compose up -d db
    export DATABASE_URL=postgresql://aima:aima@localhost:5432/aima
    pytest
"""
import dataclasses
import os
import uuid

import pytest

pytestmark = pytest.mark.skipif(not os.environ.get("DATABASE_URL"), reason="DATABASE_URL غير مضبوط")

PASSWORD = "Str0ng-pass-phrase!"


@pytest.fixture(scope="module")
def client():
    from fastapi.testclient import TestClient
    from app.main import app
    with TestClient(app) as c:
        yield c


def new_email() -> str:
    return f"user-{uuid.uuid4().hex[:12]}@example.com"


def register(client, email=None, name="مستخدم تجريبي"):
    email = email or new_email()
    r = client.post("/auth/register", json={"email": email, "password": PASSWORD, "display_name": name})
    assert r.status_code == 201, r.text
    data = r.json()
    return email, data


def auth(tokens) -> dict:
    return {"Authorization": f"Bearer {tokens['access_token']}"}


def correct_map(quiz_id):
    from app import db
    with db.connection() as conn:
        rows = conn.execute(
            "SELECT q.id AS qid, o.id AS oid, o.is_correct FROM questions q "
            "JOIN answer_options o ON o.question_id = q.id WHERE q.quiz_id = %s", (uuid.UUID(quiz_id),)).fetchall()
    result: dict = {}
    for r in rows:
        entry = result.setdefault(str(r["qid"]), {})
        entry["correct" if r["is_correct"] else "wrong"] = str(r["oid"])
    return result


def answers(quiz_id, kind):
    return {"answers": [{"question_id": q, "option_id": v[kind]} for q, v in correct_map(quiz_id).items()]}


def get_course(client, slug="ai-foundations", headers=None):
    r = client.get(f"/courses/{slug}", headers=headers or {})
    assert r.status_code == 200, r.text
    return r.json()


def get_lesson(client, course_slug, lesson_slug, headers=None):
    r = client.get(f"/courses/{course_slug}/lessons/{lesson_slug}", headers=headers or {})
    assert r.status_code == 200, r.text
    return r.json()


# ------------------------------------------------------------------ meta
def test_health(client):
    r = client.get("/health")
    assert r.status_code == 200 and r.json() == {"status": "ok"}
    assert r.headers["x-content-type-options"] == "nosniff"


# ------------------------------------------------------------------ auth
def test_register_login_me(client):
    email, tokens = register(client, name="  سارة   أحمد ")
    assert tokens["user"]["email"] == email
    assert tokens["user"]["display_name"] == "سارة أحمد"
    assert tokens["user"]["role"] == "student"
    assert "password" not in str(tokens).lower()
    me = client.get("/auth/me", headers=auth(tokens))
    assert me.status_code == 200 and me.json()["email"] == email
    login = client.post("/auth/login", json={"email": email.upper(), "password": PASSWORD})
    assert login.status_code == 200
    assert login.json()["user"]["id"] == tokens["user"]["id"]


def test_duplicate_register_409(client):
    email, _ = register(client)
    r = client.post("/auth/register", json={"email": email.upper(), "password": PASSWORD, "display_name": "نسخة"})
    assert r.status_code == 409


@pytest.mark.parametrize("payload", [
    {"email": "not-an-email", "password": PASSWORD, "display_name": "اسم"},
    {"email": "a@example.com", "password": "short", "display_name": "اسم"},
    {"email": "a@example.com", "password": "1234567890", "display_name": "اسم"},
    {"email": "a@example.com", "password": PASSWORD, "display_name": "x"},
])
def test_register_validation(client, payload):
    assert client.post("/auth/register", json=payload).status_code == 422


def test_login_failures_are_generic(client):
    email, _ = register(client)
    wrong = client.post("/auth/login", json={"email": email, "password": "wrong-password-1"})
    unknown = client.post("/auth/login", json={"email": new_email(), "password": "wrong-password-1"})
    assert wrong.status_code == unknown.status_code == 401
    assert wrong.json() == unknown.json()


def test_login_lockout_after_repeated_failures(client):
    email, _ = register(client)
    for _ in range(5):
        assert client.post("/auth/login", json={"email": email, "password": "wrong-password-1"}).status_code == 401
    locked = client.post("/auth/login", json={"email": email, "password": PASSWORD})
    assert locked.status_code == 429


def test_refresh_rotation_and_reuse_detection(client):
    _, t1 = register(client)
    r = client.post("/auth/refresh", json={"refresh_token": t1["refresh_token"]})
    assert r.status_code == 200
    t2 = r.json()
    assert t2["refresh_token"] != t1["refresh_token"]
    # إعادة استخدام الرمز القديم ترفض وتلغي كل الجلسات
    assert client.post("/auth/refresh", json={"refresh_token": t1["refresh_token"]}).status_code == 401
    assert client.post("/auth/refresh", json={"refresh_token": t2["refresh_token"]}).status_code == 401


def test_logout_revokes_refresh_token(client):
    _, t = register(client)
    assert client.post("/auth/logout", json={"refresh_token": t["refresh_token"]}).status_code == 204
    assert client.post("/auth/refresh", json={"refresh_token": t["refresh_token"]}).status_code == 401


def test_protected_endpoints_require_valid_token(client):
    assert client.get("/auth/me").status_code == 401
    assert client.get("/auth/me", headers={"Authorization": "Bearer garbage"}).status_code == 401
    assert client.get("/auth/me", headers={"Authorization": "Basic abc"}).status_code == 401
    assert client.get("/me/progress").status_code == 401
    assert client.post(f"/lessons/{uuid.uuid4()}/complete").status_code == 401


# --------------------------------------------------------------- content
def test_course_catalog(client):
    r = client.get("/courses")
    assert r.status_code == 200
    courses = r.json()
    assert len(courses) == 6
    assert [c["slug"] for c in courses][0] == "ai-foundations"
    assert all(c["lesson_count"] > 0 and c["total_minutes"] > 0 for c in courses)


def test_course_and_lesson_detail(client):
    course = get_course(client)
    assert len(course["lessons"]) == 5
    assert course["enrolled"] is False and course["certificate"] is None
    lesson = get_lesson(client, "ai-foundations", course["lessons"][0]["slug"])
    assert "Artificial Intelligence" in lesson["body_md"]
    assert lesson["quiz"]["question_count"] == 3
    assert lesson["prev_slug"] is None and lesson["next_slug"] == course["lessons"][1]["slug"]
    assert any(t["term_en"] == "Narrow AI" for t in lesson["terms"])
    assert client.get("/courses/no-such-course").status_code == 404
    assert client.get("/courses/ai-foundations/lessons/no-such").status_code == 404


def test_glossary_search(client):
    r = client.get("/glossary", params={"q": "hallucination"})
    assert r.status_code == 200
    assert any(i["term_en"] == "Hallucination" for i in r.json()["items"])
    assert client.get("/glossary", params={"q": "الهلوسة"}).json()["total"] >= 1
    # الرمز % يُعامل كحرف عادي لا كحرف بدل
    assert client.get("/glossary", params={"q": "%"}).json()["total"] == 0
    assert client.get("/glossary", params={"q": "_"}).json()["total"] == 0
    ethics = client.get("/glossary", params={"category": "ethics", "limit": 5}).json()
    assert len(ethics["items"]) == 5 and ethics["total"] > 5
    assert client.get("/glossary", params={"limit": 0}).status_code == 422


def test_prompt_library(client):
    items = client.get("/prompts").json()
    assert len(items) >= 10
    assert all({"slug", "title_ar", "template"} <= set(i) for i in items)
    only = client.get("/prompts", params={"category": "learning"}).json()
    assert only and all(i["category"] == "learning" for i in only)


# ------------------------------------------------------------------ quiz
def test_quiz_hides_correct_answers(client):
    lesson = get_lesson(client, "ai-foundations", "what-is-ai")
    r = client.get(f"/lessons/{lesson['id']}/quiz")
    assert r.status_code == 200
    quiz = r.json()
    assert len(quiz["questions"]) == 3
    for q in quiz["questions"]:
        assert len(q["options"]) == 4
        for o in q["options"]:
            assert set(o) == {"id", "text_ar"}
    assert "is_correct" not in r.text and "explanation" not in r.text


def test_quiz_submission_rules_and_scoring(client):
    _, tokens = register(client)
    h = auth(tokens)
    lesson = get_lesson(client, "ai-foundations", "what-is-ai")
    quiz_id = lesson["quiz"]["id"]
    url = f"/quizzes/{quiz_id}/attempts"

    assert client.post(url, json=answers(quiz_id, "correct")).status_code == 401

    partial = answers(quiz_id, "correct")
    partial["answers"] = partial["answers"][:-1]
    assert client.post(url, json=partial, headers=h).status_code == 422

    foreign = answers(quiz_id, "correct")
    foreign["answers"][0]["option_id"] = str(uuid.uuid4())
    assert client.post(url, json=foreign, headers=h).status_code == 422

    duplicated = answers(quiz_id, "correct")
    duplicated["answers"].append(duplicated["answers"][0])
    assert client.post(url, json=duplicated, headers=h).status_code == 422

    bad = client.post(url, json=answers(quiz_id, "wrong"), headers=h).json()
    assert bad["score_pct"] == 0 and bad["passed"] is False and bad["certificate"] is None
    assert get_lesson(client, "ai-foundations", "what-is-ai", h)["completed"] is False

    good = client.post(url, json=answers(quiz_id, "correct"), headers=h).json()
    assert good["score_pct"] == 100 and good["passed"] is True
    assert all(r["is_correct"] and r["explanation_ar"] for r in good["results"])
    assert get_lesson(client, "ai-foundations", "what-is-ai", h)["completed"] is True

    progress = client.get("/me/progress", headers=h).json()
    assert len(progress) == 1 and progress[0]["completed_lessons"] == 1 and progress[0]["total_lessons"] == 5


def test_quiz_check_works_for_guests_and_saves_nothing(client):
    from app import db
    lesson = get_lesson(client, "ai-foundations", "what-is-ai")
    quiz_id = lesson["quiz"]["id"]
    url = f"/quizzes/{quiz_id}/check"

    def attempts_count() -> int:
        with db.connection() as conn:
            return conn.execute("SELECT count(*) AS n FROM quiz_attempts WHERE quiz_id = %s",
                                (uuid.UUID(quiz_id),)).fetchone()["n"]

    before = attempts_count()
    good = client.post(url, json=answers(quiz_id, "correct"))          # بلا تسجيل دخول
    assert good.status_code == 200
    body = good.json()
    assert body["score_pct"] == 100 and body["passed"] is True and body["saved"] is False
    assert "certificate" not in body
    assert client.post(url, json=answers(quiz_id, "wrong")).json()["score_pct"] == 0
    partial = answers(quiz_id, "correct")
    partial["answers"] = partial["answers"][:-1]
    assert client.post(url, json=partial).status_code == 422
    assert attempts_count() == before


def test_completing_lessons_alone_does_not_issue_certificate(client):
    _, tokens = register(client)
    h = auth(tokens)
    course = get_course(client, "ai-ethics-safety")
    last = None
    for lesson in course["lessons"]:
        last = client.post(f"/lessons/{lesson['id']}/complete", headers=h).json()
    assert last["completed"] is True and last["certificate"] is None


def test_full_course_issues_one_verifiable_certificate(client):
    name = "أحمد الباحث"
    _, tokens = register(client, name=name)
    h = auth(tokens)
    course = get_course(client, "ai-foundations", h)
    certificate = None
    for i, item in enumerate(course["lessons"]):
        lesson = get_lesson(client, "ai-foundations", item["slug"], h)
        qid = lesson["quiz"]["id"]
        result = client.post(f"/quizzes/{qid}/attempts", json=answers(qid, "correct"), headers=h).json()
        assert result["passed"] is True
        if i < len(course["lessons"]) - 1:
            assert result["certificate"] is None
        else:
            certificate = result["certificate"]
    assert certificate and certificate["new"] is True
    code = certificate["verification_code"]

    # إعادة المحاولة لا تُصدر شهادة ثانية
    again = client.post(f"/quizzes/{qid}/attempts", json=answers(qid, "correct"), headers=h).json()
    assert again["certificate"]["verification_code"] == code and again["certificate"]["new"] is False

    mine = client.get("/certificates", headers=h).json()
    assert len(mine) == 1 and mine[0]["verification_code"] == code

    verified = client.get(f"/certificates/verify/{code.lower()}")
    assert verified.status_code == 200
    body = verified.json()
    assert body["valid"] is True and body["display_name"] == name and "email" not in body
    assert "ليست شهادة معتمدة" in body["disclaimer"]
    assert client.get("/certificates/verify/0000-0000-0000-0000").status_code == 404

    detail = get_course(client, "ai-foundations", h)
    assert detail["enrolled"] is True and detail["certificate"]["verification_code"] == code
    progress = client.get("/me/progress", headers=h).json()[0]
    assert progress["completed_at"] is not None


# ----------------------------------------------------------------- tutor
def test_tutor_requires_auth_and_reports_disabled(client):
    assert client.post("/tutor/chat", json={"message": "مرحبا"}).status_code == 401
    from app.config import get_settings
    if get_settings().tutor_enabled:
        pytest.skip("المعلم الذكي مفعّل في هذه البيئة")
    _, tokens = register(client)
    r = client.post("/tutor/chat", json={"message": "مرحبا"}, headers=auth(tokens))
    assert r.status_code == 503


def test_tutor_conversation_flow_with_fake_provider(client, monkeypatch):
    from app.config import get_settings
    from app.routers import tutor

    enabled = dataclasses.replace(get_settings(), anthropic_api_key="test-key", tutor_model="test-model",
                                  tutor_daily_limit=2)
    monkeypatch.setattr(tutor, "get_settings", lambda: enabled)
    calls = []

    def fake(system, messages):
        calls.append((system, messages))
        return f"رد رقم {len(calls)}"

    monkeypatch.setattr(tutor, "_call_anthropic", fake)
    _, tokens = register(client)
    h = auth(tokens)
    lesson = get_lesson(client, "ai-foundations", "how-llms-work")

    first = client.post("/tutor/chat", json={"message": "ما الرمز؟", "lesson_id": lesson["id"]}, headers=h)
    assert first.status_code == 200, first.text
    conv = first.json()["conversation_id"]
    assert "Large Language Model" in calls[0][0]            # نص الدرس دخل في تعليمات النظام
    assert calls[0][1] == [{"role": "user", "content": "ما الرمز؟"}]

    second = client.post("/tutor/chat", json={"message": "وضّح أكثر", "conversation_id": conv}, headers=h)
    assert second.status_code == 200
    assert [m["role"] for m in calls[1][1]] == ["user", "assistant", "user"]
    assert calls[1][1][1]["content"] == "رد رقم 1"

    # الحد اليومي (2)
    limited = client.post("/tutor/chat", json={"message": "سؤال ثالث", "conversation_id": conv}, headers=h)
    assert limited.status_code == 429

    # محادثة شخص آخر غير متاحة
    _, other = register(client)
    stolen = client.post("/tutor/chat", json={"message": "مرحبا", "conversation_id": conv}, headers=auth(other))
    assert stolen.status_code == 404
