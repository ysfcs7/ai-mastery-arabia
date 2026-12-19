#!/usr/bin/env python3
"""
فحص بنيوي لـ database/schema.sql و database/seed.sql بدون الحاجة إلى PostgreSQL.

يحوّل الأجزاء الخاصة بـ PostgreSQL (UUID, TIMESTAMPTZ, JSONB, gen_random_uuid, now)
إلى ما يقابلها في SQLite ثم ينفذ الملفين مع تفعيل المفاتيح الأجنبية، ويختبر:
  - نجاح التنفيذ وعدم وجود علاقات مكسورة
  - الأعداد المتوقعة وسلامة الاختبارات (خيار صحيح واحد لكل سؤال)
  - القيود (CHECK / UNIQUE) والفهرس الفريد للإجابة الصحيحة
  - أن إعادة تشغيل seed.sql آمنة (idempotent) حتى بعد تغيير الإجابة الصحيحة

تنبيه: هذا فحص بنيوي للمنطق، وليس بديلاً عن التشغيل على PostgreSQL الحقيقي،
وهو ما يفعله CI على GitHub عبر خدمة postgres.
"""
from __future__ import annotations

import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "content"))
import build  # noqa: E402


def to_sqlite(sql: str) -> str:
    sql = sql.replace("gen_random_uuid()", "(lower(hex(randomblob(16))))")
    sql = re.sub(r"\bnow\(\)", "CURRENT_TIMESTAMP", sql)
    sql = re.sub(r"\bUUID\b", "TEXT", sql)
    sql = re.sub(r"\bTIMESTAMPTZ\b", "TEXT", sql)
    sql = re.sub(r"\bJSONB\b", "TEXT", sql)
    return sql


class Checker:
    def __init__(self) -> None:
        self.failures = 0

    def ok(self, condition: bool, message: str) -> None:
        print(("  ✓ " if condition else "  ✗ ") + message)
        if not condition:
            self.failures += 1


def expect_error(db: sqlite3.Connection, sql: str, params: tuple = ()) -> bool:
    try:
        db.execute(sql, params)
    except sqlite3.IntegrityError:
        return True
    return False


def main() -> int:
    schema = to_sqlite((ROOT / "database" / "schema.sql").read_text(encoding="utf-8"))
    seed = to_sqlite((ROOT / "database" / "seed.sql").read_text(encoding="utf-8"))

    terms = build.load_glossary()
    prompts = build.load_prompts()
    courses = build.load_courses()
    lessons = [l for c in courses for l in c.lessons]
    questions = [qn for l in lessons for qn in l.questions]
    options = sum(len(qn.options) for qn in questions)
    lesson_terms = sum(len(l.terms) for l in lessons)

    db = sqlite3.connect(":memory:")
    db.execute("PRAGMA foreign_keys = ON")
    c = Checker()

    print("1) تنفيذ المخطط والبيانات")
    db.executescript(schema)
    db.executescript(schema)  # idempotent
    c.ok(True, "schema.sql نُفّذ مرتين دون خطأ")
    db.executescript(seed)
    c.ok(True, "seed.sql نُفّذ دون خطأ")

    def count(table: str) -> int:
        return db.execute(f"SELECT count(*) FROM {table}").fetchone()[0]

    print("2) الأعداد")
    c.ok(count("courses") == len(courses), f"الدورات = {len(courses)}")
    c.ok(count("lessons") == len(lessons), f"الدروس = {len(lessons)}")
    c.ok(count("quizzes") == len(lessons), "اختبار واحد لكل درس")
    c.ok(count("questions") == len(questions), f"الأسئلة = {len(questions)}")
    c.ok(count("answer_options") == options, f"الخيارات = {options}")
    c.ok(count("glossary_terms") == len(terms), f"القاموس = {len(terms)}")
    c.ok(count("prompt_templates") == len(prompts), f"قوالب الأوامر = {len(prompts)}")
    c.ok(count("lesson_terms") == lesson_terms, f"روابط الدروس بالمصطلحات = {lesson_terms}")

    print("3) سلامة البيانات")
    c.ok(db.execute("PRAGMA foreign_key_check").fetchall() == [], "لا توجد علاقات مكسورة")
    bad = db.execute(
        "SELECT question_id FROM answer_options GROUP BY question_id "
        "HAVING sum(is_correct) != 1").fetchall()
    c.ok(not bad, "كل سؤال له خيار صحيح واحد بالضبط")
    orphan = db.execute(
        "SELECT count(*) FROM lessons l WHERE NOT EXISTS "
        "(SELECT 1 FROM lesson_terms t WHERE t.lesson_id = l.id)").fetchone()[0]
    c.ok(orphan == 0, "كل درس مرتبط بمصطلح واحد على الأقل")
    first_positions = db.execute(
        "SELECT course_id, min(position), max(position), count(*) FROM lessons GROUP BY course_id").fetchall()
    c.ok(all(mn == 1 and mx == n for _, mn, mx, n in first_positions), "ترتيب الدروس متصل 1..n في كل دورة")

    dist = dict(db.execute("SELECT position, count(*) FROM answer_options WHERE is_correct = TRUE GROUP BY position").fetchall())
    total_q = sum(dist.values())
    c.ok(max(dist.values()) / total_q <= 0.35, f"توزيع موضع الإجابة الصحيحة متوازن: {dict(sorted(dist.items()))}")

    print("4) القيود")
    c.ok(expect_error(db, "INSERT INTO users (email, password_hash, display_name) VALUES ('A@X.COM', 'h', 'n')"),
         "رفض بريد بأحرف كبيرة")
    db.execute("INSERT INTO users (email, password_hash, display_name) VALUES ('a@x.com', 'h', 'n')")
    c.ok(expect_error(db, "INSERT INTO users (email, password_hash, display_name) VALUES ('a@x.com', 'h', 'n')"),
         "رفض بريد مكرر")
    c.ok(expect_error(db, "INSERT INTO users (email, password_hash, display_name, role) VALUES ('b@x.com', 'h', 'n', 'root')"),
         "رفض دور غير معروف")
    some_q = db.execute("SELECT id FROM questions LIMIT 1").fetchone()[0]
    c.ok(expect_error(db, "INSERT INTO answer_options (question_id, position, text_ar, is_correct) VALUES (?, 99, 'x', TRUE)",
                      (some_q,)), "رفض خيارين صحيحين في سؤال واحد")
    uid_ = db.execute("SELECT id FROM users LIMIT 1").fetchone()[0]
    c.ok(expect_error(db, "INSERT INTO quiz_attempts (user_id, quiz_id, score_pct, passed) "
                          "SELECT ?, id, 150, TRUE FROM quizzes LIMIT 1", (uid_,)), "رفض نتيجة خارج 0..100")
    c.ok(expect_error(db, "INSERT INTO lesson_progress (user_id, lesson_id) VALUES (?, 'no-such-lesson')", (uid_,)),
         "رفض علاقة بدرس غير موجود")

    print("5) إعادة تشغيل seed.sql")
    # نخرّب الإجابة الصحيحة عمداً (ننقلها لموضع مختلف) ثم نعيد الإدخال:
    # يجب أن يعود كل شيء لما في ملفات المحتوى دون خطأ في الفهرس الفريد.
    qrow = db.execute("SELECT id FROM questions ORDER BY id LIMIT 1").fetchone()[0]
    original = db.execute("SELECT position FROM answer_options WHERE question_id = ? AND is_correct = TRUE", (qrow,)).fetchone()[0]
    moved = 1 if original != 1 else 2
    db.execute("UPDATE answer_options SET is_correct = FALSE WHERE question_id = ?", (qrow,))
    db.execute("UPDATE answer_options SET is_correct = TRUE WHERE question_id = ? AND position = ?", (qrow, moved))
    c.ok(db.execute("SELECT position FROM answer_options WHERE question_id = ? AND is_correct = TRUE", (qrow,)).fetchone()[0] == moved,
         "تم نقل الإجابة الصحيحة عمداً (تخريب تجريبي)")
    db.executescript(seed)
    c.ok(count("courses") == len(courses) and count("answer_options") == options, "لا تكرار بعد إعادة التشغيل")
    bad = db.execute(
        "SELECT question_id FROM answer_options GROUP BY question_id HAVING sum(is_correct) != 1").fetchall()
    c.ok(not bad, "الإجابات الصحيحة سليمة بعد إعادة التشغيل")
    after = db.execute("SELECT position FROM answer_options WHERE question_id = ? AND is_correct = TRUE", (qrow,)).fetchone()[0]
    c.ok(after == original, f"الإجابة الصحيحة عادت من الموضع {moved} إلى {original} كما في المحتوى")

    print()
    if c.failures:
        print(f"فشل {c.failures} فحص/فحوص")
        return 1
    print("نجحت كل الفحوص البنيوية.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
