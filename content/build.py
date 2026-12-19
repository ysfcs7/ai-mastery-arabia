#!/usr/bin/env python3
"""
AI Mastery Arabia — مُدقّق المحتوى ومولّد بيانات الإدخال.

الاستخدام:
    python content/build.py            # تحقق + اكتب database/seed.sql
    python content/build.py --check    # تحقق فقط، واتأكد أن seed.sql محدّث (للـ CI)

لا يحتاج إلى أي مكتبات خارجية (Python 3.9+).
"""
from __future__ import annotations

import re
import sys
import uuid
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parent
COURSES_DIR = ROOT / "courses"
GLOSSARY_FILE = ROOT / "glossary.psv"
PROMPTS_FILE = ROOT / "prompts.psv"
SEED_FILE = ROOT.parent / "database" / "seed.sql"

# معرّفات ثابتة (UUIDv5) كي تكون إعادة تشغيل الإدخال آمنة (idempotent).
NAMESPACE = uuid.UUID("6f1c1d52-3f0b-4d38-9a73-5a1b0f6e2c11")

LEVELS = {"beginner", "intermediate", "advanced"}
SLUG_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
ARABIC_RE = re.compile(r"[\u0600-\u06FF]")
BILINGUAL_RE = re.compile(r"\([A-Za-z][^)]*\)")
GLOSSARY_CATEGORIES = {
    "foundations", "machine-learning", "llm", "prompting", "productivity",
    "engineering", "security", "ethics", "data", "learning",
}
MIN_QUESTIONS = 3


class ContentError(Exception):
    pass


@dataclass
class Option:
    text: str
    correct: bool


@dataclass
class Question:
    prompt: str
    options: list[Option] = field(default_factory=list)
    explanation: str = ""


@dataclass
class Lesson:
    slug: str
    title_ar: str
    title_en: str
    duration_min: int
    terms: list[str]
    body: str
    questions: list[Question]
    source: str


@dataclass
class Course:
    slug: str
    title_ar: str
    title_en: str
    level: str
    category: str
    description_ar: str
    description_en: str
    position: int
    lessons: list[Lesson]


@dataclass
class Term:
    term_en: str
    term_ar: str
    category: str
    definition_ar: str


@dataclass
class PromptTemplate:
    slug: str
    category: str
    title_ar: str
    title_en: str
    template: str


def uid(kind: str, *parts: str) -> str:
    return str(uuid.uuid5(NAMESPACE, kind + ":" + ":".join(parts)))


# ---------------------------------------------------------------- parsing
def parse_front_matter(text: str, source: str) -> tuple[dict[str, str], str]:
    if not text.startswith("---\n"):
        raise ContentError(f"{source}: الملف يجب أن يبدأ بسطر ---")
    end = text.find("\n---\n", 4)
    if end == -1:
        raise ContentError(f"{source}: لم يُغلق قسم front matter بسطر ---")
    meta: dict[str, str] = {}
    for line in text[4:end].splitlines():
        if not line.strip():
            continue
        if ":" not in line:
            raise ContentError(f"{source}: سطر غير صالح في front matter: {line!r}")
        key, value = line.split(":", 1)
        meta[key.strip()] = value.strip()
    return meta, text[end + 5:]


def require(meta: dict[str, str], keys: list[str], source: str) -> None:
    for key in keys:
        if not meta.get(key):
            raise ContentError(f"{source}: الحقل المطلوب '{key}' مفقود أو فارغ")


def parse_quiz(text: str, source: str) -> list[Question]:
    questions: list[Question] = []
    current: Question | None = None
    for raw in text.splitlines():
        line = raw.strip()
        if not line:
            continue
        if line.startswith("Q:"):
            current = Question(prompt=line[2:].strip())
            questions.append(current)
        elif line.startswith("- [ ]") or line.startswith("- [x]"):
            if current is None:
                raise ContentError(f"{source}: خيار قبل أي سؤال: {line!r}")
            current.options.append(Option(text=line[5:].strip(), correct=line.startswith("- [x]")))
        elif line.startswith(">"):
            if current is None:
                raise ContentError(f"{source}: شرح قبل أي سؤال: {line!r}")
            current.explanation = line[1:].strip()
        else:
            raise ContentError(f"{source}: سطر غير مفهوم في الاختبار: {line!r}")
    return questions


def validate_questions(questions: list[Question], source: str) -> None:
    if len(questions) < MIN_QUESTIONS:
        raise ContentError(f"{source}: عدد الأسئلة {len(questions)} أقل من {MIN_QUESTIONS}")
    for i, q in enumerate(questions, 1):
        where = f"{source} السؤال {i}"
        if not q.prompt:
            raise ContentError(f"{where}: نص السؤال فارغ")
        if len(q.options) < 3:
            raise ContentError(f"{where}: يلزم 3 خيارات على الأقل")
        if sum(o.correct for o in q.options) != 1:
            raise ContentError(f"{where}: يجب أن يوجد خيار صحيح واحد بالضبط")
        texts = [o.text for o in q.options]
        if any(not t for t in texts) or len(set(texts)) != len(texts):
            raise ContentError(f"{where}: خيارات فارغة أو مكررة")
        if not q.explanation:
            raise ContentError(f"{where}: الشرح مفقود")


def parse_lesson(path: Path, position: int) -> Lesson:
    source = str(path.relative_to(ROOT))
    meta, rest = parse_front_matter(path.read_text(encoding="utf-8"), source)
    require(meta, ["slug", "title_ar", "title_en", "duration_min", "terms"], source)
    if not SLUG_RE.match(meta["slug"]):
        raise ContentError(f"{source}: slug غير صالح: {meta['slug']!r}")
    try:
        duration = int(meta["duration_min"])
    except ValueError:
        raise ContentError(f"{source}: duration_min يجب أن يكون رقماً") from None
    if not 1 <= duration <= 60:
        raise ContentError(f"{source}: duration_min خارج المدى 1..60")
    parts = re.split(r"^## Quiz\s*$", rest, maxsplit=1, flags=re.MULTILINE)
    if len(parts) != 2:
        raise ContentError(f"{source}: قسم '## Quiz' مفقود")
    body = parts[0].strip()
    if not body:
        raise ContentError(f"{source}: نص الدرس فارغ")
    questions = parse_quiz(parts[1], source)
    validate_questions(questions, source)
    terms = [t.strip() for t in meta["terms"].split(",") if t.strip()]
    if len(set(terms)) != len(terms):
        raise ContentError(f"{source}: مصطلحات مكررة في terms")
    return Lesson(meta["slug"], meta["title_ar"], meta["title_en"], duration, terms,
                  body, questions, source)


def parse_course(directory: Path, position: int) -> Course:
    source = str(directory.relative_to(ROOT))
    meta_file = directory / "course.md"
    if not meta_file.exists():
        raise ContentError(f"{source}: course.md مفقود")
    meta, _ = parse_front_matter(meta_file.read_text(encoding="utf-8"), source + "/course.md")
    require(meta, ["slug", "title_ar", "title_en", "level", "category",
                   "description_ar", "description_en"], source + "/course.md")
    if not SLUG_RE.match(meta["slug"]):
        raise ContentError(f"{source}: slug غير صالح: {meta['slug']!r}")
    if meta["level"] not in LEVELS:
        raise ContentError(f"{source}: level غير صالح: {meta['level']!r}")
    lesson_files = sorted(p for p in directory.glob("*.md") if p.name != "course.md")
    if not lesson_files:
        raise ContentError(f"{source}: لا توجد دروس")
    lessons = [parse_lesson(p, i) for i, p in enumerate(lesson_files, 1)]
    slugs = [l.slug for l in lessons]
    if len(set(slugs)) != len(slugs):
        raise ContentError(f"{source}: slug مكرر بين الدروس")
    return Course(meta["slug"], meta["title_ar"], meta["title_en"], meta["level"],
                  meta["category"], meta["description_ar"], meta["description_en"],
                  position, lessons)


def read_psv(path: Path, columns: int) -> list[list[str]]:
    rows: list[list[str]] = []
    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        cells = [c.strip() for c in line.split("|")]
        if len(cells) != columns:
            raise ContentError(f"{path.name}:{n}: يلزم {columns} حقول وُجد {len(cells)}")
        if any(not c for c in cells):
            raise ContentError(f"{path.name}:{n}: حقل فارغ")
        rows.append(cells)
    return rows


def load_glossary() -> list[Term]:
    terms = [Term(*row) for row in read_psv(GLOSSARY_FILE, 4)]
    seen: set[str] = set()
    for t in terms:
        key = t.term_en.lower()
        if key in seen:
            raise ContentError(f"glossary: مصطلح مكرر: {t.term_en}")
        seen.add(key)
        if t.category not in GLOSSARY_CATEGORIES:
            raise ContentError(f"glossary: تصنيف غير معروف '{t.category}' للمصطلح {t.term_en}")
        if not ARABIC_RE.search(t.term_ar) or not ARABIC_RE.search(t.definition_ar):
            raise ContentError(f"glossary: الحقول العربية للمصطلح {t.term_en} لا تحتوي حروفاً عربية")
    return terms


def load_prompts() -> list[PromptTemplate]:
    items = [PromptTemplate(*row) for row in read_psv(PROMPTS_FILE, 5)]
    slugs = [p.slug for p in items]
    if len(set(slugs)) != len(slugs):
        raise ContentError("prompts: slug مكرر")
    for p in items:
        if not SLUG_RE.match(p.slug):
            raise ContentError(f"prompts: slug غير صالح: {p.slug}")
        p.template = p.template.replace("\\n", "\n")
    return items


def load_courses() -> list[Course]:
    dirs = sorted(d for d in COURSES_DIR.iterdir() if d.is_dir())
    courses = [parse_course(d, i) for i, d in enumerate(dirs, 1)]
    slugs = [c.slug for c in courses]
    if len(set(slugs)) != len(slugs):
        raise ContentError("slug مكرر بين الدورات")
    return courses


def cross_validate(courses: list[Course], terms: list[Term]) -> list[str]:
    """يتحقق من الربط بين الدروس والقاموس. يعيد قائمة تحذيرات (غير مانعة)."""
    known = {t.term_en for t in terms}
    warnings: list[str] = []
    for c in courses:
        for l in c.lessons:
            for term in l.terms:
                if term not in known:
                    raise ContentError(f"{l.source}: المصطلح '{term}' غير موجود في glossary.psv")
                if term.lower() not in l.body.lower():
                    warnings.append(f"{l.source}: المصطلح '{term}' مذكور في terms لكنه غير ظاهر في نص الدرس")
            if not ARABIC_RE.search(l.body):
                raise ContentError(f"{l.source}: نص الدرس لا يحتوي حروفاً عربية")
            if len(BILINGUAL_RE.findall(l.body)) < 2:
                warnings.append(f"{l.source}: عدد المصطلحات الإنجليزية بين الأقواس أقل من 2")
    return warnings



def arrange_options(options: list[Option], question_uid: str) -> list[Option]:
    """يضع الخيار الصحيح في موضع ثابت (مشتق من معرّف السؤال) ويحافظ على ترتيب بقية الخيارات.
    الهدف: منع تحيّز موضع الإجابة الصحيحة (مثلاً أن تكون غالباً الخيار الثاني)."""
    correct = next(o for o in options if o.correct)
    others = [o for o in options if not o.correct]
    target = int(uuid.UUID(question_uid).hex, 16) % len(options)
    return others[:target] + [correct] + others[target:]

# ------------------------------------------------------------- SQL output
def q(value: str) -> str:
    return "'" + value.replace("'", "''") + "'"


def generate_seed(courses: list[Course], terms: list[Term], prompts: list[PromptTemplate]) -> str:
    out: list[str] = []
    w = out.append
    w("-- ملف مولَّد تلقائياً بواسطة content/build.py — لا تعدّله يدوياً.")
    w("-- عدّل ملفات content/ ثم أعد التوليد:  python content/build.py")
    w("BEGIN;")
    w("")
    w("-- ---------- القاموس ----------")
    for t in terms:
        w("INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES "
          f"({q(uid('term', t.term_en.lower()))}, {q(t.term_en)}, {q(t.term_ar)}, {q(t.category)}, {q(t.definition_ar)}) "
          "ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, "
          "category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;")
    w("")
    w("-- ---------- قوالب الأوامر ----------")
    for p in prompts:
        w("INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES "
          f"({q(uid('prompt', p.slug))}, {q(p.slug)}, {q(p.category)}, {q(p.title_ar)}, {q(p.title_en)}, {q(p.template)}) "
          "ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, "
          "title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;")
    w("")
    for c in courses:
        cid = uid("course", c.slug)
        w(f"-- ---------- دورة: {c.slug} ----------")
        w("INSERT INTO courses (id, slug, title_ar, title_en, description_ar, description_en, level, category, position) VALUES "
          f"({q(cid)}, {q(c.slug)}, {q(c.title_ar)}, {q(c.title_en)}, {q(c.description_ar)}, {q(c.description_en)}, "
          f"{q(c.level)}, {q(c.category)}, {c.position}) "
          "ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, "
          "description_ar = EXCLUDED.description_ar, description_en = EXCLUDED.description_en, level = EXCLUDED.level, "
          "category = EXCLUDED.category, position = EXCLUDED.position, updated_at = now();")
        for pos, l in enumerate(c.lessons, 1):
            lid = uid("lesson", c.slug, l.slug)
            qid = uid("quiz", c.slug, l.slug)
            w("INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES "
              f"({q(lid)}, {q(cid)}, {q(l.slug)}, {q(l.title_ar)}, {q(l.title_en)}, {q(l.body)}, {l.duration_min}, {pos}) "
              "ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, "
              "body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();")
            w(f"DELETE FROM lesson_terms WHERE lesson_id = {q(lid)};")
            for term in l.terms:
                w("INSERT INTO lesson_terms (lesson_id, term_id) "
                  f"SELECT CAST({q(lid)} AS UUID), id FROM glossary_terms WHERE term_en = {q(term)};")
            w(f"INSERT INTO quizzes (id, lesson_id) VALUES ({q(qid)}, {q(lid)}) ON CONFLICT (id) DO NOTHING;")
            for qpos, question in enumerate(l.questions, 1):
                qq = uid("question", c.slug, l.slug, str(qpos))
                w("INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES "
                  f"({q(qq)}, {q(qid)}, {qpos}, {q(question.prompt)}, {q(question.explanation)}) "
                  "ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, "
                  "explanation_ar = EXCLUDED.explanation_ar;")
                # نُلغي علامة الصحيح أولاً حتى لا يتعارض الفهرس الفريد عند تغيير الإجابة الصحيحة
                w(f"UPDATE answer_options SET is_correct = FALSE WHERE question_id = {q(qq)};")
                for opos, option in enumerate(arrange_options(question.options, qq), 1):
                    oid = uid("option", c.slug, l.slug, str(qpos), str(opos))
                    flag = "TRUE" if option.correct else "FALSE"
                    w("INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES "
                      f"({q(oid)}, {q(qq)}, {opos}, {q(option.text)}, {flag}) "
                      "ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, "
                      "is_correct = EXCLUDED.is_correct;")
        w("")
    w("COMMIT;")
    return "\n".join(out) + "\n"


# -------------------------------------------------------------------- main
def main(argv: list[str]) -> int:
    check_only = "--check" in argv
    try:
        terms = load_glossary()
        prompts = load_prompts()
        courses = load_courses()
        warnings = cross_validate(courses, terms)
    except ContentError as exc:
        print(f"خطأ في المحتوى: {exc}", file=sys.stderr)
        return 1

    lessons = [l for c in courses for l in c.lessons]
    questions = sum(len(l.questions) for l in lessons)
    print(f"الدورات: {len(courses)} | الدروس: {len(lessons)} | الأسئلة: {questions} | "
          f"مصطلحات القاموس: {len(terms)} | قوالب الأوامر: {len(prompts)}")
    for warning in warnings:
        print("تحذير:", warning)

    seed = generate_seed(courses, terms, prompts)
    if check_only:
        current = SEED_FILE.read_text(encoding="utf-8") if SEED_FILE.exists() else ""
        if current != seed:
            print("seed.sql غير محدّث. شغّل: python content/build.py", file=sys.stderr)
            return 1
        print("seed.sql محدّث.")
        return 0
    SEED_FILE.write_text(seed, encoding="utf-8")
    print(f"تمت كتابة {SEED_FILE.relative_to(ROOT.parent)} ({len(seed):,} حرف)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
