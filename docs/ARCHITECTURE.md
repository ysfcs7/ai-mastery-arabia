# المعمارية (Architecture)

```
تطبيق الجوال (Expo / React Native)  ──HTTPS/JSON──▶  FastAPI  ──SQL──▶  PostgreSQL
                                                         │
                                                         └──(اختياري)──▶ واجهة نموذج لغوي للمعلم الذكي
content/*.md ──build.py──▶ database/seed.sql ──▶ PostgreSQL
```

## قرارات رئيسية ولماذا

1. **مخطط واحد موحد (`database/schema.sql`)**: كان في المستودع القديم ثلاث تعريفات متضاربة لجدول `users`. الآن مصدر واحد، والتطبيق يستخدم SQL صريحاً عليه بدل ORM ثانٍ قد ينحرف عنه.
2. **المحتوى ملفات Markdown في Git** ثم يُولَّد منها `seed.sql`: قابل للمراجعة (Pull Requests) والتدقيق الآلي، ومعرّفات ثابتة (UUIDv5) تجعل إعادة الإدخال آمنة.
3. **لا أسرار في التطبيق**: مفتاح النموذج اللغوي على الخادم فقط. التطبيق يتصل بخادمك.
4. **كلمات المرور** بـ scrypt (المكتبة القياسية) بمعاملات OWASP؛ رموز التحديث عشوائية تُخزَّن **مجزّأة** وتُدوَّر عند كل استخدام، وإعادة استخدام رمز قديم تلغي كل الجلسات.
5. **توزيع مواضع الإجابة الصحيحة** يُحسب تلقائياً عند التوليد لمنع تحيّز الموضع (اكتُشف أنه كان 55% في الخيار الثاني).
6. **الشهادة** تُمنح عند إتمام كل دروس الدورة والنجاح في كل اختباراتها (درجة النجاح الافتراضية 60%).
7. **تجنّب التعقيد المبكر**: لا Microservices ولا Redis ولا قاعدة متجهات الآن. تُضاف عند وجود حاجة مقيسة.

## الواجهات (Endpoints) الرئيسية

`POST /auth/register|login|refresh|logout` · `GET /auth/me` · `GET /courses` · `GET /courses/{slug}` · `GET /courses/{slug}/lessons/{lesson}` · `POST /courses/{slug}/enroll` · `POST /lessons/{id}/complete` · `GET /lessons/{id}/quiz` · `POST /quizzes/{id}/check` (زائر) · `POST /quizzes/{id}/attempts` · `GET /me/progress` · `GET /certificates` · `GET /certificates/verify/{code}` · `GET /glossary` · `GET /prompts` · `POST /tutor/chat` · `GET /health`

التوثيق التفاعلي على `/docs` في بيئة التطوير (يُعطَّل في الإنتاج).
