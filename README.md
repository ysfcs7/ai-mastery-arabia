# AI Mastery Arabia — إتقان الذكاء الاصطناعي

منصة مجانية لتعليم الذكاء الاصطناعي (Artificial Intelligence) من الصفر **بالعربية**، مع بقاء المصطلحات الإنجليزية بجانب العربية.

> **الحالة: نسخة أولى أساسية (v0.1)**، وليست منتجاً مكتملاً. اقرأ [`docs/STATUS.md`](docs/STATUS.md) لمعرفة ما اختُبر فعلاً وما لم يُختبر وما لم يُبنَ بعد.

## ما الموجود

| المكوّن | الوصف |
|---|---|
| `content/` | المنهج: **6 دورات، 28 درساً، 84 سؤال اختبار، 112 مصطلحاً ثنائي اللغة، 13 قالب أوامر**، بصيغة Markdown سهلة التحرير. |
| `database/` | `schema.sql` (مخطط PostgreSQL الموحد، 18 جدولاً) و`seed.sql` (مولَّد تلقائياً من `content/`). |
| `backend/` | واجهة برمجية FastAPI: حسابات، دورات، دروس، اختبارات، تقدم، شهادات إتمام، قاموس، معلم ذكي اختياري، ووضع الزائر (دون حساب). |
| `mobile/` | تطبيق Expo / React Native (Android وiOS من كود واحد) بواجهة عربية RTL. |
| `tools/` | فحوص المخطط والبيانات. |
| `docs/` | الحالة والمعمارية ودليل المحتوى والنشر. القديم في `docs/planning-archive/`. |

## تشغيل سريع

### 1) الخادم وقاعدة البيانات (Docker)

```bash
cp .env.example .env
# ضع في .env قيمة JWT_SECRET (التعليمات داخل الملف)
docker compose up --build
```

ثم افتح <http://localhost:8000/docs> لتجربة الواجهة البرمجية.

### 2) تطبيق الجوال

```bash
cd mobile
cp .env.example .env        # عدّل EXPO_PUBLIC_API_URL إن لزم
npm install
npx expo install --fix      # يضبط الإصدارات المتوافقة مع Expo
npx expo start              # ثم افتحه بتطبيق Expo Go على الجوال أو بمحاكي
```

عنوان الخادم من المحاكي: Android = `http://10.0.2.2:8000`، iOS = `http://localhost:8000`. من جهاز حقيقي استخدم عنوان حاسوبك في الشبكة المحلية.
أول تشغيل بعد التثبيت قد يحتاج إعادة فتح التطبيق مرة واحدة ليسري اتجاه RTL.

### 3) الاختبارات

```bash
python content/build.py --check          # المحتوى + seed.sql محدّث
python tools/check_sql_sqlite.py         # فحص بنيوي للمخطط
cd backend && pip install -r requirements-dev.txt
python -m unittest tests.test_security   # اختبارات الأمان (بدون قاعدة بيانات)
DATABASE_URL=postgresql://aima:aima@localhost:5432/aima pytest   # التكامل (يحتاج docker compose up -d db)
```

يشغّل GitHub Actions كل ذلك تلقائياً عند كل دفع (`.github/workflows/ci.yml`).

## تعديل المحتوى

انظر [`docs/CONTENT_GUIDE.md`](docs/CONTENT_GUIDE.md). باختصار: عدّل ملفات `content/` ثم `python content/build.py` وارفع التغييرات مع `database/seed.sql`.

## الترخيص

MIT — انظر `LICENSE`. المحتوى التعليمي يحتاج مراجعة مختص قبل النشر العام (انظر `docs/STATUS.md`).
