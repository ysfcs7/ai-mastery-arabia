-- =====================================================================
-- AI Mastery Arabia — المخطط الموحد لقاعدة البيانات (PostgreSQL 14+)
-- مصدر الحقيقة الوحيد للمخطط. يحل محل الملفات المتضاربة القديمة
-- (users.sql, auth_tables.sql, postgresql_schema.sql ... إلخ).
-- التنفيذ:  psql "$DATABASE_URL" -f database/schema.sql
-- الملف قابل لإعادة التشغيل (IF NOT EXISTS).
-- =====================================================================

-- ---------- الهوية والمصادقة ----------
CREATE TABLE IF NOT EXISTS users (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email             TEXT NOT NULL UNIQUE,
    password_hash     TEXT NOT NULL,
    display_name      TEXT NOT NULL,
    role              TEXT NOT NULL DEFAULT 'student'
                      CHECK (role IN ('student', 'instructor', 'admin')),
    locale            TEXT NOT NULL DEFAULT 'ar',
    is_active         BOOLEAN NOT NULL DEFAULT TRUE,
    email_verified_at TIMESTAMPTZ,
    created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT users_email_lowercase CHECK (email = lower(email))
);

-- رموز التحديث/إعادة تعيين كلمة المرور/التحقق من البريد.
-- نخزّن تجزئة الرمز (SHA-256) فقط، لا الرمز نفسه.
CREATE TABLE IF NOT EXISTS auth_tokens (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id     UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    purpose     TEXT NOT NULL
                CHECK (purpose IN ('refresh', 'password_reset', 'email_verification')),
    token_hash  TEXT NOT NULL UNIQUE,
    expires_at  TIMESTAMPTZ NOT NULL,
    used_at     TIMESTAMPTZ,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_auth_tokens_user ON auth_tokens(user_id, purpose);

-- ---------- المحتوى التعليمي ----------
CREATE TABLE IF NOT EXISTS courses (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    slug            TEXT NOT NULL UNIQUE,
    title_ar        TEXT NOT NULL,
    title_en        TEXT NOT NULL,
    description_ar  TEXT NOT NULL,
    description_en  TEXT NOT NULL,
    level           TEXT NOT NULL CHECK (level IN ('beginner', 'intermediate', 'advanced')),
    category        TEXT NOT NULL,
    position        INTEGER NOT NULL DEFAULT 0,
    is_published    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS lessons (
    id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    course_id     UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    slug          TEXT NOT NULL,
    title_ar      TEXT NOT NULL,
    title_en      TEXT NOT NULL,
    body_md       TEXT NOT NULL,
    duration_min  INTEGER NOT NULL CHECK (duration_min > 0),
    position      INTEGER NOT NULL,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (course_id, slug)
);
CREATE INDEX IF NOT EXISTS idx_lessons_course ON lessons(course_id, position);

CREATE TABLE IF NOT EXISTS glossary_terms (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    term_en        TEXT NOT NULL UNIQUE,
    term_ar        TEXT NOT NULL,
    category       TEXT NOT NULL,
    definition_ar  TEXT NOT NULL,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_glossary_category ON glossary_terms(category);

CREATE TABLE IF NOT EXISTS lesson_terms (
    lesson_id  UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
    term_id    UUID NOT NULL REFERENCES glossary_terms(id) ON DELETE CASCADE,
    PRIMARY KEY (lesson_id, term_id)
);

CREATE TABLE IF NOT EXISTS prompt_templates (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    slug       TEXT NOT NULL UNIQUE,
    category   TEXT NOT NULL,
    title_ar   TEXT NOT NULL,
    title_en   TEXT NOT NULL,
    template   TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- الاختبارات ----------
CREATE TABLE IF NOT EXISTS quizzes (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lesson_id       UUID NOT NULL UNIQUE REFERENCES lessons(id) ON DELETE CASCADE,
    pass_score_pct  INTEGER NOT NULL DEFAULT 60 CHECK (pass_score_pct BETWEEN 0 AND 100)
);

CREATE TABLE IF NOT EXISTS questions (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    quiz_id         UUID NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
    position        INTEGER NOT NULL,
    prompt_ar       TEXT NOT NULL,
    explanation_ar  TEXT NOT NULL,
    UNIQUE (quiz_id, position)
);

CREATE TABLE IF NOT EXISTS answer_options (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_id  UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    position     INTEGER NOT NULL,
    text_ar      TEXT NOT NULL,
    is_correct   BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (question_id, position)
);
-- خيار صحيح واحد كحد أقصى لكل سؤال (ويتحقق سكربت المحتوى من وجود واحد على الأقل).
CREATE UNIQUE INDEX IF NOT EXISTS uq_one_correct_option
    ON answer_options(question_id) WHERE is_correct = TRUE;

-- ---------- التقدم والتسجيل ----------
CREATE TABLE IF NOT EXISTS enrollments (
    id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id       UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    course_id     UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    enrolled_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    completed_at  TIMESTAMPTZ,
    UNIQUE (user_id, course_id)
);
CREATE INDEX IF NOT EXISTS idx_enrollments_course ON enrollments(course_id);

CREATE TABLE IF NOT EXISTS lesson_progress (
    user_id       UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    lesson_id     UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
    completed_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, lesson_id)
);
CREATE INDEX IF NOT EXISTS idx_lesson_progress_lesson ON lesson_progress(lesson_id);

CREATE TABLE IF NOT EXISTS quiz_attempts (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id     UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    quiz_id     UUID NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
    score_pct   INTEGER NOT NULL CHECK (score_pct BETWEEN 0 AND 100),
    passed      BOOLEAN NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user_quiz ON quiz_attempts(user_id, quiz_id);

CREATE TABLE IF NOT EXISTS quiz_attempt_answers (
    attempt_id   UUID NOT NULL REFERENCES quiz_attempts(id) ON DELETE CASCADE,
    question_id  UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    option_id    UUID NOT NULL REFERENCES answer_options(id) ON DELETE CASCADE,
    is_correct   BOOLEAN NOT NULL,
    PRIMARY KEY (attempt_id, question_id)
);

-- شهادة إتمام (Completion Certificate) — ليست شهادة معتمدة أكاديمياً.
CREATE TABLE IF NOT EXISTS certificates (
    id                 UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id            UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    course_id          UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    verification_code  TEXT NOT NULL UNIQUE,
    issued_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (user_id, course_id)
);

-- ---------- المعلم الذكي ----------
CREATE TABLE IF NOT EXISTS tutor_conversations (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id     UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    lesson_id   UUID REFERENCES lessons(id) ON DELETE SET NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_tutor_conversations_user ON tutor_conversations(user_id);

CREATE TABLE IF NOT EXISTS tutor_messages (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    conversation_id  UUID NOT NULL REFERENCES tutor_conversations(id) ON DELETE CASCADE,
    role             TEXT NOT NULL CHECK (role IN ('user', 'assistant')),
    content          TEXT NOT NULL,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_tutor_messages_conv ON tutor_messages(conversation_id, created_at);

-- ---------- التدقيق ----------
CREATE TABLE IF NOT EXISTS audit_logs (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id     UUID REFERENCES users(id) ON DELETE SET NULL,
    action      TEXT NOT NULL,
    subject     TEXT,
    ip          TEXT,
    metadata    JSONB NOT NULL DEFAULT '{}',
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_audit_action_subject ON audit_logs(action, subject, created_at);
