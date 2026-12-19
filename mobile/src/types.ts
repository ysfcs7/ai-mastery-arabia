export type User = { id: string; email: string; display_name: string; role: string; locale: string };

export type Tokens = {
  access_token: string;
  refresh_token: string;
  token_type: string;
  expires_in: number;
  user: User;
};

export type CourseSummary = {
  id: string; slug: string; title_ar: string; title_en: string;
  description_ar: string; description_en: string;
  level: 'beginner' | 'intermediate' | 'advanced'; category: string;
  lesson_count: number; total_minutes: number;
};

export type LessonSummary = {
  id: string; slug: string; title_ar: string; title_en: string;
  duration_min: number; position: number; completed: boolean;
};

export type Certificate = { verification_code: string; issued_at: string; new?: boolean };

export type CourseDetail = Omit<CourseSummary, 'lesson_count' | 'total_minutes'> & {
  lessons: LessonSummary[]; enrolled: boolean; certificate: Certificate | null;
};

export type Term = { term_en: string; term_ar: string; definition_ar: string };

export type Lesson = {
  id: string; slug: string; title_ar: string; title_en: string; body_md: string;
  duration_min: number; course_slug: string; course_title_ar: string;
  terms: Term[]; quiz: { id: string; pass_score_pct: number; question_count: number } | null;
  completed: boolean; prev_slug: string | null; next_slug: string | null;
};

export type Quiz = {
  quiz_id: string; pass_score_pct: number;
  questions: { id: string; position: number; prompt_ar: string; options: { id: string; text_ar: string }[] }[];
};

export type AttemptResult = {
  attempt_id?: string; saved?: boolean; score_pct: number; passed: boolean; pass_score_pct: number;
  results: { question_id: string; option_id: string; is_correct: boolean; correct_option_id: string; explanation_ar: string }[];
  certificate?: Certificate | null;
};

export type ProgressItem = {
  course_id: string; slug: string; title_ar: string; title_en: string;
  total_lessons: number; completed_lessons: number; completed_at: string | null;
};

export type GlossaryItem = { term_en: string; term_ar: string; category: string; definition_ar: string };

export type RootStackParams = {
  Courses: undefined;
  CourseDetail: { slug: string };
  Lesson: { courseSlug: string; lessonSlug: string };
  Quiz: { lessonId: string; lessonTitle: string; courseSlug: string };
  Tutor: { lessonId?: string; lessonTitle?: string };
  Glossary: undefined;
  Profile: undefined;
  Login: undefined;
  Register: undefined;
};
