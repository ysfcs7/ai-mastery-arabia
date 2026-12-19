-- ملف مولَّد تلقائياً بواسطة content/build.py — لا تعدّله يدوياً.
-- عدّل ملفات content/ ثم أعد التوليد:  python content/build.py
BEGIN;

-- ---------- القاموس ----------
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('b892d1bd-1b7a-5187-af6e-22ff9fe9efc9', 'Artificial Intelligence', 'الذكاء الاصطناعي', 'foundations', 'مجال في علوم الحاسوب يهدف إلى بناء أنظمة تؤدي مهاماً تتطلب عادة ذكاءً بشرياً، كفهم اللغة والتعرف على الصور واتخاذ القرارات.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('1252d672-fd77-5583-b056-04f3926c9edf', 'Narrow AI', 'الذكاء الاصطناعي الضيق', 'foundations', 'أنظمة تتقن مهمة أو مجالاً محدداً، وهو النوع المستخدم فعلياً اليوم.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('64c0159c-807f-51fb-bdb8-0780fd97a30b', 'Artificial General Intelligence', 'الذكاء الاصطناعي العام', 'foundations', 'مفهوم نظري لنظام يؤدي أي مهمة فكرية يؤديها الإنسان؛ لا يوجد اتفاق على تعريفه الدقيق أو موعد تحققه.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('50af5eaa-f348-5e85-ac8b-c08ca7143e69', 'Machine Learning', 'تعلم الآلة', 'machine-learning', 'فرع من الذكاء الاصطناعي تتعلم فيه الأنظمة أنماطاً من البيانات بدلاً من قواعد تُكتب يدوياً.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('5b12f378-4961-5130-b89e-60a5b100006d', 'Deep Learning', 'التعلم العميق', 'machine-learning', 'فرع من تعلم الآلة يستخدم شبكات عصبية متعددة الطبقات لتعلم تمثيلات معقدة من البيانات.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('3e93cb19-7829-5d30-9097-49d442a102af', 'Generative AI', 'الذكاء الاصطناعي التوليدي', 'foundations', 'نماذج تنتج محتوى جديداً كالنصوص والصور والصوت والشيفرة البرمجية.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('f67155a2-6cc1-5967-835b-1bfc840d62fa', 'Model', 'النموذج', 'machine-learning', 'الناتج النهائي لعملية التدريب: بنية رياضية وأوزان تحدد كيف يحوّل المدخلات إلى مخرجات.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('93d606e1-ac32-51f0-b152-6fc1ca2bacb7', 'Training', 'التدريب', 'machine-learning', 'عملية ضبط أوزان النموذج تدريجياً من خلال أمثلة كثيرة لتقليل الخطأ.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7a081ea7-cc40-5652-8ea7-2f8a2bf82ca2', 'Inference', 'الاستدلال', 'machine-learning', 'استخدام النموذج المدرَّب لإنتاج مخرجات من مدخلات جديدة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('e4e1d425-39fd-52df-a54a-cea71ffb899d', 'Large Language Model', 'النموذج اللغوي الكبير', 'llm', 'نموذج تعلم عميق دُرِّب على كميات ضخمة من النصوص لتوليد اللغة وفهمها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('17149e76-f83d-5b55-89b1-c23c54a756b3', 'Token', 'الرمز', 'llm', 'وحدة نصية يتعامل معها النموذج، وقد تكون كلمة أو جزءاً من كلمة أو علامة ترقيم.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('85bdc149-8243-5b51-af28-56bc8e85ddee', 'Context Window', 'نافذة السياق', 'llm', 'أقصى كمية من الرموز يستطيع النموذج معالجتها في طلب واحد، وتشمل المدخلات والمخرجات.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('92d80de7-fdac-529e-81f4-c84183a3ad6e', 'Temperature', 'درجة الحرارة', 'llm', 'إعداد يتحكم في عشوائية التوليد؛ القيم المنخفضة أكثر ثباتاً والعالية أكثر تنوعاً.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7b7793eb-9cb9-5ade-b972-3237d4857400', 'Hallucination', 'الهلوسة', 'llm', 'إنتاج النموذج معلومة خاطئة أو مختلقة بأسلوب واثق يبدو مقنعاً.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('a0cdf625-9f5e-5947-8cd8-2501a93d1381', 'Knowledge Cutoff', 'تاريخ انتهاء المعرفة', 'llm', 'التاريخ الذي تنتهي عنده بيانات تدريب النموذج، فلا يعرف بذاته ما بعده.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('873d8d95-6d72-53c8-a0a5-4f09e3fb521a', 'Bias', 'التحيز', 'ethics', 'ميل منهجي في البيانات أو النموذج ينتج نتائج غير عادلة أو غير ممثِّلة لفئات معينة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7668e5e4-844b-5c73-adca-69488d75a26f', 'Verification', 'التحقق', 'foundations', 'التأكد من صحة المعلومة أو المخرجات بمصادر موثوقة ومستقلة قبل الاعتماد عليها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('56390a36-ee13-5425-aad1-c3c07a900c65', 'Privacy', 'الخصوصية', 'ethics', 'حق الأفراد في التحكم بمعلوماتهم الشخصية وكيفية جمعها واستخدامها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('9a0584a0-84b9-5f35-87d9-4fab90222b24', 'Data Minimization', 'تقليل البيانات', 'ethics', 'مبدأ جمع وإرسال وحفظ أقل قدر من البيانات اللازم لتحقيق الغرض.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7c8717f0-02ad-5dcb-b884-fdd6c10a2e6e', 'Human in the Loop', 'الإنسان في الحلقة', 'ethics', 'إبقاء إنسان يراجع القرارات أو المخرجات أو يوافق عليها قبل تنفيذها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('788f23a1-404a-5e6d-9987-064536782608', 'Prompt', 'الأمر', 'prompting', 'النص أو التعليمات التي تُعطى للنموذج لتوجيه إجابته.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('06c5ec69-def7-5b32-bb63-62d9813970b1', 'Prompt Engineering', 'هندسة الأوامر', 'prompting', 'ممارسة صياغة الأوامر وتجربتها وتحسينها للحصول على مخرجات مفيدة ومتسقة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('0d505df4-5430-540a-a0bc-aafc3d2dd473', 'Role Prompting', 'تحديد الدور', 'prompting', 'أسلوب يُطلب فيه من النموذج التصرف بدور معين، مثل محرر لغوي أو معلم.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('0d5d66f8-1ebe-58fc-baf9-ddf0ab1cac22', 'Zero-Shot Prompting', 'الطلب المباشر دون أمثلة', 'prompting', 'طلب مهمة من النموذج دون إعطائه أي مثال على الناتج المطلوب.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('5685964a-3fa5-57d1-90ea-fd67a9f903bb', 'Few-Shot Prompting', 'التعلم بالأمثلة داخل الأمر', 'prompting', 'تضمين مثال أو أكثر على المدخل والمخرج المطلوب داخل الأمر ليقلد النموذج النمط.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('78ad2843-6492-5ffe-b5dc-2df88651b17d', 'Delimiter', 'الفاصل', 'prompting', 'علامة أو بنية تفصل أجزاء الأمر، كالتعليمات عن النص المراد معالجته.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('e7567140-e8fe-556f-889d-83d946e168a4', 'Structured Output', 'المخرجات المنظمة', 'prompting', 'مخرجات بصيغة ثابتة قابلة للمعالجة، مثل JSON أو جدول.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('dc66757e-0910-5040-8e8f-8c68f4ae8e64', 'JSON', 'جيسون', 'engineering', 'صيغة نصية خفيفة لتمثيل البيانات على شكل أزواج مفتاح وقيمة وقوائم، شائعة في تبادل البيانات.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('b9d89074-7c0e-5e0a-a998-399232b68e76', 'Schema', 'المخطط', 'engineering', 'وصف رسمي لبنية البيانات: أسماء الحقول وأنواعها وقيودها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('5948ce3a-6518-54f3-9dbf-bd15ff049218', 'Iteration', 'التحسين المتكرر', 'prompting', 'تكرار دورة التجربة والملاحظة والتعديل لتحسين النتيجة تدريجياً.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('bbdbfad5-bb93-56bf-9869-8ee26267a2d9', 'Chain of Thought', 'التفكير المتسلسل', 'prompting', 'أسلوب يُطلب فيه من النموذج تقسيم المسألة وشرح الخطوات قبل الوصول إلى الجواب.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('387c5e4e-2e08-5480-8c9e-e27ca1c1e97b', 'System Prompt', 'تعليمات النظام', 'prompting', 'تعليمات ثابتة تحدد دور النموذج وأسلوبه وحدوده طوال المحادثة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('f31bb585-2dd6-52de-9b08-7401be3af552', 'Prompt Injection', 'حقن الأوامر', 'security', 'هجوم يُدرج فيه نص يحاول تغيير تعليمات النموذج أو سلوكه، وقد يأتي من محتوى خارجي.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7eb83d1f-d5c4-5eac-9438-1e5bfc7e7d25', 'Draft', 'المسودة', 'productivity', 'نسخة أولية من النص تُراجع وتُحسّن قبل اعتمادها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('88e3d08e-565e-5a4b-8eea-bb8ba70bf26b', 'Tone', 'النبرة', 'productivity', 'الأسلوب العاطفي والرسمي للنص، كأن يكون ودياً أو رسمياً أو مختصراً.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('edbad9ad-45f1-53e1-99f1-b36a5daa37f2', 'Summarization', 'التلخيص', 'productivity', 'اختصار نص طويل في صيغة أقصر تحافظ على أهم أفكاره.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('a537150d-819f-587d-8d5c-7eb9cd70bd58', 'Citation', 'المصدر المرجعي', 'productivity', 'إشارة إلى المصدر الذي استُمدت منه المعلومة، ويجب التحقق من وجوده وصحته.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('2d8e50be-dfbd-5d7f-bf06-ec3fb39b75da', 'Formula', 'الصيغة', 'productivity', 'تعبير في جداول البيانات يحسب قيمة انطلاقاً من خلايا أو قيم أخرى.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('5b5ad963-1e79-5f7b-95c8-6265dabf82c8', 'Data Cleaning', 'تنظيف البيانات', 'data', 'معالجة الأخطاء والتكرارات والقيم المفقودة وعدم الاتساق في البيانات قبل استخدامها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('e195be86-28ae-5c38-a62c-ff0247983f37', 'Active Recall', 'الاسترجاع النشط', 'learning', 'أسلوب تعلم يعتمد على محاولة تذكر المعلومة بنفسك بدل إعادة قراءتها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('1c7bbb88-3eaf-5d1c-9563-e8765a004724', 'Feynman Technique', 'تقنية فاينمان', 'learning', 'تقنية تعلم تشرح فيها المفهوم بكلمات بسيطة لاكتشاف ثغرات فهمك.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('52850029-4c45-5821-b925-4c6651d5c302', 'Supervised Learning', 'التعلم الخاضع للإشراف', 'machine-learning', 'تعلم من أمثلة مُعنونة تحتوي على الإجابات الصحيحة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('32b47e92-0b40-5e19-bce0-efacb1c3ce60', 'Unsupervised Learning', 'التعلم غير الخاضع للإشراف', 'machine-learning', 'تعلم من بيانات بلا عناوين لاكتشاف بنية أو أنماط فيها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('b5165683-d177-556c-9c5f-f06b89056aa6', 'Reinforcement Learning', 'التعلم التعزيزي', 'machine-learning', 'تعلم عميل بالتجربة والخطأ داخل بيئة عبر مكافآت على الأفعال الجيدة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('277e04c2-e1b9-5663-be9f-e8481960e214', 'Classification', 'التصنيف', 'machine-learning', 'مهمة تنبؤ بفئة من مجموعة فئات محددة، مثل مزعج أو غير مزعج.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('168486f3-f6df-5207-94e7-b01335b1e9ce', 'Regression', 'الانحدار', 'machine-learning', 'مهمة تنبؤ بقيمة رقمية مستمرة، مثل سعر منزل.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('6639154c-bdd6-554d-9512-482819788bc8', 'Clustering', 'التجميع', 'machine-learning', 'تقسيم البيانات إلى مجموعات متشابهة دون عناوين مسبقة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('0fba865d-1d63-5ee7-819d-63669fbac111', 'Feature', 'الخاصية', 'machine-learning', 'متغير يُدخل إلى النموذج كمعطى للتنبؤ، مثل مساحة المنزل.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('1c521799-300f-548d-a6f4-6a5243cb7af3', 'Label', 'العنوان', 'machine-learning', 'القيمة الصحيحة أو الهدف الذي نريد من النموذج أن يتنبأ به.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ab99b08f-bd38-50cd-961e-a6d2479bf1c1', 'Training Set', 'مجموعة التدريب', 'machine-learning', 'الجزء من البيانات الذي يتعلم منه النموذج.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('1fb66af4-4175-5df1-a782-575ff4ec5915', 'Validation Set', 'مجموعة التحقق', 'machine-learning', 'جزء من البيانات يُستخدم لضبط الإعدادات ومقارنة النماذج أثناء التطوير.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ab5bbace-f5a4-5ed0-9079-6d921303f6d2', 'Test Set', 'مجموعة الاختبار', 'machine-learning', 'جزء من البيانات يُحفظ جانباً لتقييم نهائي صادق على بيانات لم يرها النموذج.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('32d8129f-e68d-52d4-ac4f-72a763442f03', 'Overfitting', 'الفرط في التخصيص', 'machine-learning', 'حفظ النموذج تفاصيل بيانات التدريب وضجيجها فيضعف أداؤه على بيانات جديدة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('c8e3af6f-74b6-5475-8332-2b59066c8ef8', 'Underfitting', 'قصور التخصيص', 'machine-learning', 'بساطة النموذج الزائدة بحيث لا يلتقط النمط في البيانات.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('2dba5918-116a-5e05-a7a8-6751ee1ca846', 'Data Leakage', 'تسرب البيانات', 'machine-learning', 'وصول معلومات من الاختبار أو من المستقبل إلى التدريب مما يعطي نتائج متفائلة مضللة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ea4861fd-4fee-519c-87cc-786ef1a009c5', 'Accuracy', 'الدقة الكلية', 'machine-learning', 'نسبة التنبؤات الصحيحة من إجمالي التنبؤات، وقد تضلل مع البيانات غير المتوازنة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('fbc503c3-83c5-5595-9073-02448d2f310c', 'Precision', 'الدقة الموجبة', 'machine-learning', 'من بين ما صنفه النموذج إيجابياً، نسبة ما كان إيجابياً فعلاً.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('df2a4fa3-351b-5732-8931-d1387ba414e8', 'Recall', 'الاستدعاء', 'machine-learning', 'من بين الحالات الإيجابية الحقيقية، نسبة ما اكتشفه النموذج.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('f34a5b04-ddda-5009-b7db-97dec7c87ccd', 'F1 Score', 'مقياس F1', 'machine-learning', 'المتوسط التوافقي بين الدقة الموجبة والاستدعاء.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('38eaa6cd-7aa5-513d-b98c-2654215daaf5', 'Confusion Matrix', 'مصفوفة الالتباس', 'machine-learning', 'جدول يلخص التنبؤات الصحيحة والخاطئة لكل فئة في مهمة التصنيف.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('4945c961-dbaa-5207-8655-a2179f5b33cd', 'Neural Network', 'الشبكة العصبية', 'machine-learning', 'نموذج رياضي من طبقات من العقد المتصلة بأوزان، مستوحى فكرياً من الدماغ.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('2243d8f6-ab43-59c4-8bd9-a8c45f89a6fb', 'Weight', 'الوزن', 'machine-learning', 'رقم قابل للتعلم يحدد قوة تأثير مدخل على مخرج داخل النموذج.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ceeab2f5-ce9e-5f88-b13c-53d7d3bc598c', 'Loss Function', 'دالة الخسارة', 'machine-learning', 'دالة تقيس مقدار خطأ النموذج ويسعى التدريب إلى تقليلها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('0934d4ef-6a33-5876-95c4-31b03e326b78', 'Gradient Descent', 'النزول التدريجي', 'machine-learning', 'خوارزمية تعدّل الأوزان خطوة بخطوة في الاتجاه الذي يقلل الخسارة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('c0d2a904-4626-58c3-85ff-707f5a7fa5ee', 'Backpropagation', 'الانتشار العكسي', 'machine-learning', 'طريقة لحساب تأثير كل وزن في الخطأ لتحديثه أثناء تدريب الشبكات العصبية.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('250f6a50-1fe8-5dad-82ac-5512e9d717d8', 'Activation Function', 'دالة التنشيط', 'machine-learning', 'دالة تُطبَّق على ناتج العقدة لإدخال اللاخطية التي تسمح بتعلم أنماط معقدة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('4e363428-d40c-5249-ae0b-e34cce55e1d2', 'Epoch', 'الدورة التدريبية', 'machine-learning', 'مرور كامل واحد على كل بيانات التدريب أثناء التدريب.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ec02a370-6c45-5759-9863-ff84edf312d7', 'Hyperparameter', 'المعامل الفائق', 'machine-learning', 'إعداد يحدده المطور قبل التدريب، مثل معدل التعلم، ولا يتعلمه النموذج بنفسه.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('934987fa-694d-5ff1-8522-d1e409e20782', 'Parameter', 'المعامل', 'machine-learning', 'قيمة داخلية يتعلمها النموذج أثناء التدريب، ومنها الأوزان.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('cf62dd0f-4cba-50ff-8d1c-447166e66a07', 'Natural Language Processing', 'معالجة اللغات الطبيعية', 'foundations', 'مجال يُعنى بتمكين الحاسوب من فهم اللغة البشرية وتوليدها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('e95a5683-b5a7-5e55-9ec7-c7e5cd579469', 'Computer Vision', 'الرؤية الحاسوبية', 'foundations', 'مجال يُعنى بتمكين الحاسوب من فهم الصور والفيديو.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('993e2e07-bca5-53d0-8220-8e7b80c7bac7', 'Transformer', 'المحوّل', 'llm', 'بنية شبكة عصبية تعتمد على آلية الانتباه، وهي أساس أغلب النماذج اللغوية الكبيرة الحالية.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('f95cd1b7-44c6-501b-96c5-acbf48196297', 'Attention Mechanism', 'آلية الانتباه', 'llm', 'آلية تتيح للنموذج وزن أهمية أجزاء المدخل المختلفة عند معالجة كل جزء.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('824e0651-e211-58e4-b13d-03496db0a646', 'Pre-training', 'التدريب المسبق', 'llm', 'المرحلة الأولى لتدريب النموذج على كميات ضخمة من البيانات لتعلم أنماط عامة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('a7a81952-775f-5456-b3a4-36123da6558b', 'Fine-Tuning', 'الضبط الدقيق', 'llm', 'مواصلة تدريب نموذج مدرَّب مسبقاً على بيانات أخص لتكييفه مع مهمة أو أسلوب.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('8a2b6658-f4cc-57db-b77b-2a5b04a3ceea', 'Multimodal Model', 'النموذج متعدد الوسائط', 'llm', 'نموذج يتعامل مع أكثر من نوع من البيانات، كالنص والصورة والصوت.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7afd2fde-e925-5347-8799-2a911725a1ad', 'Alignment', 'المواءمة', 'ethics', 'جهود جعل سلوك النموذج متوافقاً مع أهداف البشر وقيمهم وتعليماتهم.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('3649b0da-f517-54fc-82ac-3482332dd9e9', 'Benchmark', 'اختبار مرجعي', 'machine-learning', 'مجموعة اختبارات موحدة تُستخدم لمقارنة أداء النماذج، ولا تعكس دائماً الأداء في حالتك.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('a03b717d-0d73-5550-b8b1-86d0b42bcfb0', 'Embedding', 'التضمين', 'engineering', 'تمثيل رقمي (متجه) لمعنى نص أو صورة بحيث تتقارب العناصر المتشابهة في المعنى.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('6992ca90-d4ff-50de-9d57-570aa1c0e8a0', 'Vector Database', 'قاعدة بيانات المتجهات', 'engineering', 'قاعدة بيانات مُحسّنة لتخزين المتجهات والبحث السريع عن أقربها لمتجه معين.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('df9ac138-400b-56b3-bc50-9c53088b4bfe', 'Retrieval-Augmented Generation', 'التوليد المعزز بالاسترجاع', 'engineering', 'تقنية تجلب معلومات من مصادر خارجية وتضيفها إلى الأمر قبل أن يجيب النموذج.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('aa88c4c9-e39b-57cf-9a7d-17202aeefc5d', 'Chunking', 'التقطيع', 'engineering', 'تقسيم المستندات الطويلة إلى مقاطع أصغر مناسبة للتضمين والاسترجاع.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('0d2466b0-b445-51f5-90c5-0c89007140f1', 'Semantic Search', 'البحث الدلالي', 'engineering', 'بحث يعتمد على معنى النص وليس مطابقة الكلمات الحرفية.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('8befba2d-282e-5ef6-898e-7af6eec157a0', 'Grounding', 'التأصيل', 'engineering', 'ربط إجابات النموذج بمصادر أو بيانات موثوقة يمكن الرجوع إليها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('70e5740b-370a-57c1-82d2-a56a75650f7e', 'API', 'الواجهة البرمجية', 'engineering', 'وسيلة تتيح لبرنامج أن يتعامل مع خدمة أو برنامج آخر وفق قواعد محددة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('52218b98-2e33-5f06-8ad4-76492fde67ec', 'API Key', 'مفتاح الواجهة', 'engineering', 'رمز سري يعرّف تطبيقك لدى مزود الخدمة ويجب حفظه على الخادم فقط.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('86f7a44f-456a-554a-b439-47b06fac64d4', 'Stateless', 'عديم الحالة', 'engineering', 'نظام لا يحتفظ بذاكرة عن الطلبات السابقة؛ يجب إرسال السياق المطلوب مع كل طلب.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('deb1b3bd-70ba-537b-97f6-9fc21f50f4af', 'Streaming', 'البث', 'engineering', 'استقبال الإجابة على دفعات أثناء توليدها بدلاً من انتظارها كاملة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('e117ef83-663c-5faa-872c-1c096b08bb50', 'Rate Limit', 'حد المعدل', 'engineering', 'حد أقصى لعدد الطلبات أو الرموز المسموح بها خلال فترة زمنية.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('16640af0-d2c0-5ec7-a719-85578937de1a', 'Latency', 'زمن الاستجابة', 'engineering', 'الزمن المستغرق بين إرسال الطلب واستلام الإجابة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('01b586fc-6740-577f-ad62-485af0f7d882', 'Tool Use', 'استخدام الأدوات', 'engineering', 'تمكين النموذج من طلب تنفيذ أدوات أو خدمات خارجية لإنجاز المهمة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('f274ba5b-679b-500f-a941-d7b1f6d4defb', 'Function Calling', 'استدعاء الدوال', 'engineering', 'آلية يقترح فيها النموذج استدعاء دالة بمعاملات محددة وينفذها تطبيقك.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('c7c9a1c8-a9eb-51b5-ac48-174d666734e3', 'AI Agent', 'الوكيل الذكي', 'engineering', 'نظام يستخدم نموذجاً لتحقيق هدف عبر دورة من التخطيط والفعل والملاحظة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('cbd864a1-7a59-577e-a83c-251510e024c9', 'Agentic Loop', 'دورة الوكيل', 'engineering', 'التكرار المستمر بين التفكير واستخدام الأداة وقراءة النتيجة حتى تحقق الهدف.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('b51254af-ce95-540f-8bb4-617e3a0a339a', 'Guardrails', 'ضوابط الحماية', 'security', 'قيود وفحوص تحد من سلوك النظام غير المرغوب أو الخطر.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('97bff6ce-7ba6-5264-9481-d8e35d0cca3f', 'Least Privilege', 'أقل صلاحية', 'security', 'مبدأ منح أي مكون أضيق الصلاحيات التي يحتاجها فقط.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ba76941d-39d2-5c29-9821-1345f5520170', 'Evaluation', 'التقييم', 'engineering', 'قياس جودة النظام بمنهجية باستخدام أمثلة ومعايير محددة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('1b5cc759-d66d-59f7-a3bb-c5c96a7539b1', 'Red Teaming', 'الاختبار العدائي', 'security', 'محاولة منظمة لكسر النظام أو إخراجه عن سلوكه لاكتشاف الثغرات قبل المهاجمين.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ceb32c48-7946-5235-96b0-58869a6c4e35', 'Sampling Bias', 'تحيز العينة', 'ethics', 'عدم تمثيل البيانات المجمعة للواقع أو للفئات المعنية بشكل صحيح.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ef02ec43-de2f-5968-b68e-81d9598c7f00', 'Fairness', 'الإنصاف', 'ethics', 'السعي لمعاملة الأفراد والفئات بعدالة؛ ولا يوجد تعريف رياضي واحد يناسب كل الحالات.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('99c59bb9-57ba-5155-bd66-65be17f470d1', 'Transparency', 'الشفافية', 'ethics', 'الإفصاح عن كيفية استخدام الذكاء الاصطناعي وحدوده وبياناته حين يهم ذلك المعنيين.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7712c137-0ea7-55e8-a3a8-cc25046acec0', 'Explainability', 'القابلية للتفسير', 'ethics', 'القدرة على شرح أسباب مخرجات النموذج بطريقة يفهمها البشر.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('6d369f86-5860-5aea-a38d-6ce1013eff89', 'Personal Data', 'البيانات الشخصية', 'ethics', 'أي معلومة تدل على شخص محدد أو يمكن أن تدل عليه.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('3d99b81a-a8b0-5c49-b055-66f1860de192', 'Consent', 'الموافقة', 'ethics', 'قبول صريح ومستنير من الشخص على جمع بياناته واستخدامها لغرض محدد.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('e5d6c139-ee8a-51a8-b841-c24fcc721e2c', 'Anonymization', 'إخفاء الهوية', 'ethics', 'معالجة البيانات بحيث يصعب ربطها بشخص محدد، وهي أصعب مما يبدو.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('ca0a13ec-7b47-5bad-b8d6-ec18d45a170e', 'Copyright', 'حقوق المؤلف', 'ethics', 'حقوق قانونية تحمي الأعمال الإبداعية، وتتفاوت أحكامها بين الدول.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('dcf89335-1dbd-5960-aa41-e1567e2f0bc4', 'Plagiarism', 'الانتحال', 'ethics', 'تقديم عمل الآخرين أو عمل مولّد على أنه جهدك حيث تشترط القواعد الأصالة.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('2b71da4c-2dd7-5911-81aa-d23776d18c7b', 'Misinformation', 'المعلومات المضللة', 'ethics', 'معلومات خاطئة أو مضللة تنتشر عن قصد أو بغير قصد.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('7906a28b-33b5-5713-bb67-f83cabde1643', 'Deepfake', 'التزييف العميق', 'ethics', 'محتوى صوتي أو مرئي مصنوع أو معدّل بالذكاء الاصطناعي ليبدو حقيقياً.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('91864425-fc73-5486-b3bd-59c259a8afcd', 'Provenance', 'أصل المحتوى', 'ethics', 'معرفة مصدر المحتوى الأصلي وتاريخه وسلسلة تعديلاته.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('a1dcc725-c34e-5545-85bf-df88d1524293', 'Data Poisoning', 'تسميم البيانات', 'security', 'إدخال بيانات خبيثة في بيانات التدريب لإفساد سلوك النموذج.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;
INSERT INTO glossary_terms (id, term_en, term_ar, category, definition_ar) VALUES ('d4ffdb5d-bac7-5a22-963c-200e65b399d6', 'Synthetic Data', 'بيانات اصطناعية', 'data', 'بيانات مولّدة صناعياً لمحاكاة بيانات حقيقية، ويجب فحص جودتها وتحيزاتها.') ON CONFLICT (id) DO UPDATE SET term_en = EXCLUDED.term_en, term_ar = EXCLUDED.term_ar, category = EXCLUDED.category, definition_ar = EXCLUDED.definition_ar;

-- ---------- قوالب الأوامر ----------
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('c59535bc-dce5-505f-871b-a24e17feaf92', 'summarize-for-audience', 'productivity', 'تلخيص لجمهور محدد', 'Summarize for an audience', 'لخّص النص التالي في {عدد} نقاط لـ {الجمهور}، بلغة بسيطة وبدون مصطلحات معقدة.
إن لم تجد معلومة في النص فقل "غير مذكور" ولا تخمّن.
"""
{النص}
"""') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('a7eb5613-737c-5b9c-bb74-893a3adcc893', 'rewrite-tone', 'writing', 'إعادة صياغة بنبرة مختلفة', 'Rewrite in a different tone', 'أعد صياغة النص التالي بنبرة {رسمية/ودية/مختصرة} مع الحفاظ على المعنى والحقائق كما هي ودون إضافة معلومات جديدة.
"""
{النص}
"""') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('30097174-4fa6-55b4-b6a1-0f0f2b9a0a3d', 'email-draft', 'writing', 'مسودة بريد إلكتروني', 'Email draft', 'اكتب مسودة بريد إلكتروني إلى {المستلم} بهدف {الهدف}. النبرة {النبرة}. الطول {عدد} كلمة تقريباً. النقاط التي يجب ذكرها:
{النقاط}') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('415eb5a2-0592-5351-9532-cb149d724514', 'explain-at-level', 'learning', 'شرح بمستوى محدد', 'Explain at a level', 'اشرح مفهوم {المفهوم} لشخص مستواه {مبتدئ/متوسط/متقدم} في 3 فقرات قصيرة، مع مثال من الحياة اليومية، وضع المصطلح الإنجليزي بين قوسين بعد كل مصطلح عربي.') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('1fde5d87-f560-5c39-8009-7af405706b8b', 'quiz-me', 'learning', 'اختبرني', 'Quiz me', 'اطرح عليّ {عدد} أسئلة عن {الموضوع} واحداً تلو الآخر. انتظر إجابتي قبل أن تعطيني الصواب، ثم صحح إجابتي واشرح الخطأ إن وُجد.') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('d5f8513c-ffc3-53e2-9d29-a35f4dc16f2d', 'critique-my-answer', 'learning', 'نقد إجابتي', 'Critique my answer', 'هذه إجابتي عن السؤال التالي. لا تعطني الإجابة الصحيحة مباشرة؛ حدد نقاط القوة ونقاط الضعف، واسألني سؤالاً يقودني لتحسينها.
السؤال: {السؤال}
إجابتي: {إجابتك}') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('c5fb9dc2-8e92-5e2e-a6d1-4d1d10811294', 'extract-json', 'engineering', 'استخراج بيانات بصيغة JSON', 'Extract data as JSON', 'استخرج من النص التالي الحقول المطلوبة وأعد النتيجة JSON فقط بلا أي شرح: {الحقول وأنواعها}. إذا غاب حقل فاجعل قيمته null.
"""
{النص}
"""') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('a9e7ff1d-69b3-555b-9890-445f01340976', 'spreadsheet-formula', 'productivity', 'صيغة جدول بيانات', 'Spreadsheet formula', 'أنا أستخدم {Excel/Google Sheets}. أعمدتي: {أسماء الأعمدة}. أريد صيغة تفعل ما يلي: {الوصف}. أعطني الصيغة مع شرح مختصر ومثالاً بقيم صغيرة أستطيع اختبارها.') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('0142855b-6bd2-5bbf-a236-bac6b38d37ac', 'code-review', 'engineering', 'مراجعة كود', 'Code review', 'راجع الكود التالي ({اللغة}) من حيث: الأخطاء المحتملة، والأمان، والأداء، وقابلية القراءة. رتب الملاحظات حسب الأهمية، واقترح تعديلاً لكل ملاحظة مهمة.
```
{الكود}
```') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('b4eb8f0e-6ed2-548a-94cc-79049cbb565d', 'compare-options', 'productivity', 'مقارنة خيارات', 'Compare options', 'قارن بين الخيارات التالية: {الخيارات} لغرض {الهدف}. ضع النتيجة في جدول بالمعايير: {المعايير}. ثم أعطني توصية مع ذكر الافتراضات التي اعتمدت عليها، وما الذي قد يغيّر توصيتك.') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('6483d2e1-bc8f-5eaf-983e-48fcc47dcef1', 'brainstorm-ideas', 'writing', 'عصف ذهني', 'Brainstorm ideas', 'أعطني {عدد} أفكاراً متنوعة لـ {الموضوع} موجهة إلى {الجمهور}. صنّفها حسب سهولة التنفيذ، وأشر إلى أفضل ثلاث أفكار مع السبب.') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('d77bffb9-928c-5d5c-9abc-6ce91f52f363', 'fact-check-claims', 'research', 'فحص ادعاءات', 'Fact-check claims', 'حدد في النص التالي كل ادعاء يمكن التحقق منه، وصنّفه: (يمكن التحقق منه ببحث بسيط / يحتاج مصدراً متخصصاً / رأي). لا تؤكد صحة أي ادعاء من ذاكرتك؛ اقترح فقط كيف أتحقق منه.
"""
{النص}
"""') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;
INSERT INTO prompt_templates (id, slug, category, title_ar, title_en, template) VALUES ('6c13be66-6cdf-58c9-a715-f639529743b5', 'tutor-system-prompt', 'engineering', 'تعليمات نظام لمعلم ذكاء اصطناعي', 'Tutor system prompt', 'أنت معلم يشرح الذكاء الاصطناعي بالعربية الواضحة ويضع المصطلح الإنجليزي بين قوسين بعد المصطلح العربي. اشرح بمستوى المتعلم، وأعط أمثلة بسيطة، واعترف حين لا تعرف أو حين تكون المعلومة قابلة للتغير، ولا تقدم نصائح طبية أو قانونية أو مالية متخصصة.') ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, category = EXCLUDED.category, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, template = EXCLUDED.template;

-- ---------- دورة: ai-foundations ----------
INSERT INTO courses (id, slug, title_ar, title_en, description_ar, description_en, level, category, position) VALUES ('1793eb07-97cc-5d99-8515-ec310ec52822', 'ai-foundations', 'أساسيات الذكاء الاصطناعي', 'AI Foundations', 'ابدأ من الصفر: افهم ما هو الذكاء الاصطناعي (Artificial Intelligence)، وكيف تعمل النماذج اللغوية، وما حدودها، وكيف تستخدمها بأمان.', 'Start from zero: what AI is, how language models work, their limits, and how to use them safely.', 'beginner', 'foundations', 1) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, description_ar = EXCLUDED.description_ar, description_en = EXCLUDED.description_en, level = EXCLUDED.level, category = EXCLUDED.category, position = EXCLUDED.position, updated_at = now();
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('38abbda1-1a17-5e17-a2d3-550d88a6fbc4', '1793eb07-97cc-5d99-8515-ec310ec52822', 'what-is-ai', 'ما هو الذكاء الاصطناعي؟', 'What is Artificial Intelligence?', '## الفكرة الأساسية

**الذكاء الاصطناعي (Artificial Intelligence – AI)** هو مجال في علوم الحاسوب يهدف إلى بناء أنظمة تؤدي مهاماً تتطلب عادةً ذكاءً بشرياً، مثل فهم اللغة، والتعرف على الصور، والتنبؤ، واتخاذ القرارات.

الذكاء الاصطناعي ليس سحراً ولا وعياً. هو برمجيات تتعلم **أنماطاً (Patterns)** من البيانات، ثم تستخدمها لإنتاج مخرجات جديدة.

## أنواع من حيث القدرة

- **الذكاء الاصطناعي الضيق (Narrow AI):** نظام يتقن مهمة محددة، مثل الترجمة أو فلترة البريد المزعج. كل الأنظمة المستخدمة اليوم من هذا النوع.
- **الذكاء الاصطناعي العام (Artificial General Intelligence – AGI):** نظام نظري يؤدي أي مهمة فكرية يؤديها الإنسان. لا يوجد اتفاق بين الباحثين على تعريفه الدقيق، ولا على موعد تحققه.

## أمثلة من حياتك اليومية

ترجمة النصوص، واقتراحات الفيديوهات، وفتح الهاتف بالوجه، وتصحيح الإملاء، والمساعدات الحوارية مثل Claude وغيره.

## الخلاصة

تعامل مع الذكاء الاصطناعي كأداة قوية لها نقاط قوة وحدود، لا كخبير معصوم. ستتعلم في الدروس التالية كيف تعمل، وأين تخطئ.', 8, 1) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '38abbda1-1a17-5e17-a2d3-550d88a6fbc4';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('38abbda1-1a17-5e17-a2d3-550d88a6fbc4' AS UUID), id FROM glossary_terms WHERE term_en = 'Artificial Intelligence';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('38abbda1-1a17-5e17-a2d3-550d88a6fbc4' AS UUID), id FROM glossary_terms WHERE term_en = 'Narrow AI';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('38abbda1-1a17-5e17-a2d3-550d88a6fbc4' AS UUID), id FROM glossary_terms WHERE term_en = 'Artificial General Intelligence';
INSERT INTO quizzes (id, lesson_id) VALUES ('3f3434e5-a1cd-5114-8b57-3ffaae5fdb45', '38abbda1-1a17-5e17-a2d3-550d88a6fbc4') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('b7a6589f-1394-5ce2-bf81-dd3b9771237f', '3f3434e5-a1cd-5114-8b57-3ffaae5fdb45', 1, 'أي وصف أدق للأنظمة المستخدمة اليوم؟', 'الأنظمة الحالية متخصصة في مهام أو مجالات، حتى لو بدت عامة في الحوار.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'b7a6589f-1394-5ce2-bf81-dd3b9771237f';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6678fce3-6942-515c-8df5-fbcf611d3381', 'b7a6589f-1394-5ce2-bf81-dd3b9771237f', 1, 'ذكاء اصطناعي عام (AGI) يفهم كل شيء مثل الإنسان', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('357834b9-5eb3-5475-998e-d82d83fcfe84', 'b7a6589f-1394-5ce2-bf81-dd3b9771237f', 2, 'برامج تفكر بوعي وإرادة خاصة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4439c901-a3d7-5f54-b969-940b5f8f9889', 'b7a6589f-1394-5ce2-bf81-dd3b9771237f', 3, 'قواعد بيانات تخزن كل إجابة مسبقاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('31ced2ec-890c-514b-8526-009db7c51aea', 'b7a6589f-1394-5ce2-bf81-dd3b9771237f', 4, 'ذكاء اصطناعي ضيق (Narrow AI) يتقن مهام محددة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('e5050feb-baa4-5630-b925-964a66f3e02e', '3f3434e5-a1cd-5114-8b57-3ffaae5fdb45', 2, 'ما الذي يميز الذكاء الاصطناعي الحديث عن البرنامج التقليدي؟', 'التعلم من البيانات هو الفارق الجوهري، وهو ما يجعله مرناً ولكن غير مضمون الدقة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'e5050feb-baa4-5630-b925-964a66f3e02e';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('dc2aca0a-d5d9-516a-b1ec-f14e81dfa457', 'e5050feb-baa4-5630-b925-964a66f3e02e', 1, 'لا يحتاج إلى حاسوب', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c72414b4-2be0-55bf-b2fe-4da919a3102d', 'e5050feb-baa4-5630-b925-964a66f3e02e', 2, 'يعمل دائماً بلا أخطاء', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('bfb65559-0184-586b-b7ee-14aa16bbc02b', 'e5050feb-baa4-5630-b925-964a66f3e02e', 3, 'يتعلم أنماطاً من البيانات بدلاً من الاعتماد على قواعد كتبها المبرمج كلها', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('206fb660-55fa-5865-9e96-0f5cf8f213db', 'e5050feb-baa4-5630-b925-964a66f3e02e', 4, 'يملك مشاعر', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('bce52d83-023a-5ee8-9ad2-aeadd009a755', '3f3434e5-a1cd-5114-8b57-3ffaae5fdb45', 3, 'ما الموقف الصحيح من مخرجات الذكاء الاصطناعي؟', 'المراجعة البشرية هي ضمان الجودة، وخاصة في القرارات المهمة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'bce52d83-023a-5ee8-9ad2-aeadd009a755';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d44b54a1-645e-5096-9c43-273b33fe2620', 'bce52d83-023a-5ee8-9ad2-aeadd009a755', 1, 'مصدر نهائي لا يُراجع', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('40a16535-db98-522f-850b-df123d096cb4', 'bce52d83-023a-5ee8-9ad2-aeadd009a755', 2, 'أداة مفيدة تحتاج إلى مراجعة بشرية', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('fb61bf94-151f-5a2c-9224-b5239780c460', 'bce52d83-023a-5ee8-9ad2-aeadd009a755', 3, 'لا فائدة منها إطلاقاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('16768023-5bf1-504a-9aee-b48cbfd6d196', 'bce52d83-023a-5ee8-9ad2-aeadd009a755', 4, 'تصلح للقرارات الطبية دون مراجعة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('b9341211-e17b-5a0e-8760-bc1a947115b5', '1793eb07-97cc-5d99-8515-ec310ec52822', 'ai-ml-dl-genai', 'الذكاء الاصطناعي وتعلم الآلة والتعلم العميق', 'AI, Machine Learning, Deep Learning and Generative AI', '## كيف ترتبط هذه المصطلحات؟

تُستخدم هذه المصطلحات كأنها مترادفة، لكنها متداخلة كدوائر، كل دائرة داخل التي قبلها:

1. **الذكاء الاصطناعي (AI):** المجال الأوسع.
2. **تعلم الآلة (Machine Learning – ML):** فرع من AI تتعلم فيه الأنظمة من **البيانات (Data)** بدلاً من قواعد تُكتب يدوياً.
3. **التعلم العميق (Deep Learning – DL):** فرع من ML يستخدم **شبكات عصبية (Neural Networks)** متعددة الطبقات.
4. **الذكاء الاصطناعي التوليدي (Generative AI – GenAI):** نماذج تُنتج محتوى جديداً كالنصوص والصور والصوت، وأغلبها مبني على التعلم العميق.

## مصطلحان لا غنى عنهما

- **النموذج (Model):** الناتج النهائي لعملية التعلم؛ ملف يحتوي أرقاماً تسمى **الأوزان (Weights)** تحدد سلوكه.
- **التدريب (Training):** العملية التي يضبط فيها النظام أوزانه من خلال أمثلة كثيرة.

## مثال للتمييز

- **برنامج بقواعد:** إذا احتوت الرسالة كلمة "فوز بجائزة" فهي مزعجة. (ليس تعلماً)
- **تعلم آلة:** تعطي النظام آلاف الرسائل المصنفة، فيتعلم بنفسه ما يميز المزعج.
- **ذكاء توليدي:** تطلب منه كتابة رسالة جديدة بأسلوب معين فيولدها.', 9, 2) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'b9341211-e17b-5a0e-8760-bc1a947115b5';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b9341211-e17b-5a0e-8760-bc1a947115b5' AS UUID), id FROM glossary_terms WHERE term_en = 'Machine Learning';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b9341211-e17b-5a0e-8760-bc1a947115b5' AS UUID), id FROM glossary_terms WHERE term_en = 'Deep Learning';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b9341211-e17b-5a0e-8760-bc1a947115b5' AS UUID), id FROM glossary_terms WHERE term_en = 'Generative AI';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b9341211-e17b-5a0e-8760-bc1a947115b5' AS UUID), id FROM glossary_terms WHERE term_en = 'Model';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b9341211-e17b-5a0e-8760-bc1a947115b5' AS UUID), id FROM glossary_terms WHERE term_en = 'Training';
INSERT INTO quizzes (id, lesson_id) VALUES ('a99e038e-f1d9-5b23-a866-da8cedec8066', 'b9341211-e17b-5a0e-8760-bc1a947115b5') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('afc2bda8-352a-55d2-be81-0187e5a0a261', 'a99e038e-f1d9-5b23-a866-da8cedec8066', 1, 'ما العلاقة بين تعلم الآلة (ML) والذكاء الاصطناعي (AI)؟', 'ML طريقة لتحقيق الذكاء الاصطناعي عبر التعلم من البيانات.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'afc2bda8-352a-55d2-be81-0187e5a0a261';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b0ed3bff-3bba-53d0-a5fb-d5485ba35b96', 'afc2bda8-352a-55d2-be81-0187e5a0a261', 1, 'هما اسمان لشيء واحد تماماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('17f5422e-7d6e-584c-bba8-c8bb76adc7d7', 'afc2bda8-352a-55d2-be81-0187e5a0a261', 2, 'تعلم الآلة فرع من الذكاء الاصطناعي', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('04d16010-11b6-5486-9a9a-aa68654917bc', 'afc2bda8-352a-55d2-be81-0187e5a0a261', 3, 'الذكاء الاصطناعي فرع من تعلم الآلة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('cfbc394b-1e2a-5878-a5cd-29f165e9abe4', 'afc2bda8-352a-55d2-be81-0187e5a0a261', 4, 'لا علاقة بينهما', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('1a0f522f-7dcf-52af-b730-fc32735836a4', 'a99e038e-f1d9-5b23-a866-da8cedec8066', 2, 'ما المقصود بتدريب النموذج (Training)؟', 'أثناء التدريب تُعدَّل الأوزان تدريجياً لتقليل الخطأ على الأمثلة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '1a0f522f-7dcf-52af-b730-fc32735836a4';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('be526ad4-b89d-5a1d-af38-414f11862431', '1a0f522f-7dcf-52af-b730-fc32735836a4', 1, 'ضبط أوزان النموذج من خلال أمثلة كثيرة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e7118e1c-ac8f-5791-9453-537dbf9abe81', '1a0f522f-7dcf-52af-b730-fc32735836a4', 2, 'كتابة قواعد يدوية لكل حالة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('0269d98d-98bf-517c-9774-ad5f6d1ebd54', '1a0f522f-7dcf-52af-b730-fc32735836a4', 3, 'تخزين الإجابات في جدول', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('74db3193-2ae5-5ee0-a729-62f88e98bfb1', '1a0f522f-7dcf-52af-b730-fc32735836a4', 4, 'ترجمة النموذج إلى لغة أخرى', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('80bc979f-df58-51df-989a-68451fad12a1', 'a99e038e-f1d9-5b23-a866-da8cedec8066', 3, 'أي من التالي يُعد ذكاءً اصطناعياً توليدياً (Generative AI)؟', 'التوليدي يُنتج محتوى جديداً، أما التصنيف فيختار من فئات جاهزة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '80bc979f-df58-51df-989a-68451fad12a1';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('675d7f45-f8c0-5464-88f6-f01c15a616be', '80bc979f-df58-51df-989a-68451fad12a1', 1, 'فلتر يصنف البريد إلى مزعج وغير مزعج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('41e0d855-6975-5cd4-a328-f47c043a64b6', '80bc979f-df58-51df-989a-68451fad12a1', 2, 'نظام يكتب مقالاً جديداً بناءً على طلبك', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('78290a30-de53-534f-95e9-01fd544fcd00', '80bc979f-df58-51df-989a-68451fad12a1', 3, 'جدول بيانات يجمع أرقاماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('99375754-f738-5b30-a3d9-5fa9a639ecba', '80bc979f-df58-51df-989a-68451fad12a1', 4, 'برنامج يرتب الأسماء أبجدياً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('e8b7c74c-e910-5b1e-926c-d8e33827c4ee', '1793eb07-97cc-5d99-8515-ec310ec52822', 'how-llms-work', 'كيف تعمل النماذج اللغوية الكبيرة؟', 'How Large Language Models Work', '## النموذج اللغوي الكبير (LLM)

**النموذج اللغوي الكبير (Large Language Model – LLM)** نموذج تعلم عميق دُرِّب على كميات ضخمة من النصوص، وهو القاعدة التي تقوم عليها المساعدات الحوارية.

## الفكرة المبسطة: توقع الجزء التالي

يتعلم النموذج أثناء التدريب أن يتوقع **الرمز (Token)** التالي بعد نص معين. الرمز قطعة نصية قد تكون كلمة أو جزءاً من كلمة أو علامة ترقيم. عند الاستخدام (**الاستدلال – Inference**) يولّد الإجابة رمزاً بعد رمز.

لهذا ينتج نصاً سلساً، لكنه **لا يبحث في قاعدة معلومات** ولا يتحقق من الحقيقة تلقائياً. هو يولّد ما يبدو الأرجح لغوياً.

## مفاهيم تؤثر في استخدامك

- **نافذة السياق (Context Window):** أقصى كمية نص (بالرموز) يستطيع النموذج التعامل معها في طلب واحد: كلامك وسجل المحادثة وإجابته. ما يتجاوزها لا يراه.
- **درجة الحرارة (Temperature):** إعداد يتحكم في العشوائية؛ القيم المنخفضة تعطي إجابات أكثر ثباتاً، والعالية أكثر تنوعاً.
- **الرموز والتكلفة:** تُحسب حدود النماذج وتكلفتها غالباً بعدد الرموز، والنص العربي قد يستهلك رموزاً أكثر من الإنجليزي بحسب النموذج.', 11, 3) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'e8b7c74c-e910-5b1e-926c-d8e33827c4ee';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('e8b7c74c-e910-5b1e-926c-d8e33827c4ee' AS UUID), id FROM glossary_terms WHERE term_en = 'Large Language Model';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('e8b7c74c-e910-5b1e-926c-d8e33827c4ee' AS UUID), id FROM glossary_terms WHERE term_en = 'Token';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('e8b7c74c-e910-5b1e-926c-d8e33827c4ee' AS UUID), id FROM glossary_terms WHERE term_en = 'Context Window';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('e8b7c74c-e910-5b1e-926c-d8e33827c4ee' AS UUID), id FROM glossary_terms WHERE term_en = 'Inference';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('e8b7c74c-e910-5b1e-926c-d8e33827c4ee' AS UUID), id FROM glossary_terms WHERE term_en = 'Temperature';
INSERT INTO quizzes (id, lesson_id) VALUES ('4214502f-626b-5a67-b4c0-56fa338d66fe', 'e8b7c74c-e910-5b1e-926c-d8e33827c4ee') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('7f9b1a67-867e-5f9c-a390-e339852f1f2d', '4214502f-626b-5a67-b4c0-56fa338d66fe', 1, 'ما المهمة الأساسية التي يتعلمها النموذج اللغوي أثناء التدريب؟', 'التوليد المتتابع للرموز هو أساس عمل النموذج، وليس البحث أو التحقق.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '7f9b1a67-867e-5f9c-a390-e339852f1f2d';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('0f7de5ab-46a2-5a47-80a5-3ec52484c3c6', '7f9b1a67-867e-5f9c-a390-e339852f1f2d', 1, 'حفظ ملايين الإجابات الجاهزة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('bb21b5f7-3404-5425-9252-6a7fd3fbaa35', '7f9b1a67-867e-5f9c-a390-e339852f1f2d', 2, 'توقع الرمز (Token) التالي في النص', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e8b46474-7445-5297-8420-03e8583a1b9e', '7f9b1a67-867e-5f9c-a390-e339852f1f2d', 3, 'البحث في الإنترنت لحظياً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('dfab5e79-4ba8-5687-8b59-d4e1687f4e19', '7f9b1a67-867e-5f9c-a390-e339852f1f2d', 4, 'التحقق من صحة كل معلومة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('af0737da-04c7-5280-b4eb-ae05b6388e8a', '4214502f-626b-5a67-b4c0-56fa338d66fe', 2, 'ماذا تعني نافذة السياق (Context Window)؟', 'إذا طالت المحادثة عن النافذة فقد لا يرى النموذج الأجزاء القديمة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'af0737da-04c7-5280-b4eb-ae05b6388e8a';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('04851d6a-15ec-515e-bf53-05b65aa00a23', 'af0737da-04c7-5280-b4eb-ae05b6388e8a', 1, 'عدد اللغات التي يفهمها النموذج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('232bd1b4-9a01-5ca7-909f-d69923f0fc19', 'af0737da-04c7-5280-b4eb-ae05b6388e8a', 2, 'سرعة الإنترنت المطلوبة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('408cc766-703b-597d-bea7-2beb62529f98', 'af0737da-04c7-5280-b4eb-ae05b6388e8a', 3, 'أقصى كمية نص يستطيع النموذج معالجتها في الطلب الواحد', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('40d3adb1-021f-5a77-b6fa-fb62f2c68122', 'af0737da-04c7-5280-b4eb-ae05b6388e8a', 4, 'عدد المستخدمين المتزامنين', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('2d6b45bd-9a56-5dc5-8518-f5e7858d7e0c', '4214502f-626b-5a67-b4c0-56fa338d66fe', 3, 'ما أثر رفع درجة الحرارة (Temperature)؟', 'الحرارة العالية تزيد التنوع، لكنها لا تضمن الصحة وقد تزيد الأخطاء.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '2d6b45bd-9a56-5dc5-8518-f5e7858d7e0c';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('67021636-6d2d-5fc2-985d-9d012fa303ce', '2d6b45bd-9a56-5dc5-8518-f5e7858d7e0c', 1, 'تزداد العشوائية وتنوع الإجابات', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7dbde1da-ceab-54d3-9e33-d51e10a33128', '2d6b45bd-9a56-5dc5-8518-f5e7858d7e0c', 2, 'تزداد الدقة دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d6a1b0be-60f9-5e65-963c-054129b1706a', '2d6b45bd-9a56-5dc5-8518-f5e7858d7e0c', 3, 'تتوقف الهلوسة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('bb4509ac-86cf-5bf6-bb59-aa033b92910f', '2d6b45bd-9a56-5dc5-8518-f5e7858d7e0c', 4, 'يصبح النموذج أسرع دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('bc4af60f-f5b3-521c-a310-a80ba2e434e9', '1793eb07-97cc-5d99-8515-ec310ec52822', 'limits-and-hallucinations', 'حدود الذكاء الاصطناعي والهلوسة', 'Limits of AI and Hallucinations', '## لماذا يخطئ بثقة؟

**الهلوسة (Hallucination)** أن يُنتج النموذج معلومة خاطئة أو مختلقة بأسلوب واثق ومقنع. قد تكون اسم دراسة غير موجودة، أو رقماً غير صحيح، أو رابطاً وهمياً.

السبب أن النموذج يولّد الأرجح لغوياً، وليس بالضرورة الأصح واقعياً.

## حدود أخرى مهمة

- **تاريخ انتهاء المعرفة (Knowledge Cutoff):** النموذج لا يعرف أحداثاً بعد انتهاء بيانات تدريبه، إلا إذا زُوّد بأداة بحث أو بمعلومات في الطلب.
- **التحيز (Bias):** قد تعكس المخرجات تحيزات موجودة في بيانات التدريب.
- **الحساب والمنطق الدقيق:** قد يخطئ في عمليات حسابية أو خطوات منطقية طويلة.
- **السياق المحدود:** لا يرى إلا ما دخل نافذة السياق.

## عادة التحقق (Verification)

1. اعتبر المخرجات **مسودة** لا حقيقة.
2. افتح المصادر المذكورة بنفسك وتأكد أنها موجودة وتقول ما نُسب إليها.
3. قارن المعلومات المهمة بمصدرين موثوقين.
4. كلما زادت أهمية القرار (صحة، مال، قانون) زادت صرامة التحقق.', 10, 4) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'bc4af60f-f5b3-521c-a310-a80ba2e434e9';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('bc4af60f-f5b3-521c-a310-a80ba2e434e9' AS UUID), id FROM glossary_terms WHERE term_en = 'Hallucination';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('bc4af60f-f5b3-521c-a310-a80ba2e434e9' AS UUID), id FROM glossary_terms WHERE term_en = 'Knowledge Cutoff';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('bc4af60f-f5b3-521c-a310-a80ba2e434e9' AS UUID), id FROM glossary_terms WHERE term_en = 'Bias';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('bc4af60f-f5b3-521c-a310-a80ba2e434e9' AS UUID), id FROM glossary_terms WHERE term_en = 'Verification';
INSERT INTO quizzes (id, lesson_id) VALUES ('8f21535d-e213-5c85-bce4-103e7a914bd9', 'bc4af60f-f5b3-521c-a310-a80ba2e434e9') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('efad8e23-01e5-50d9-bb56-16d6438c33ec', '8f21535d-e213-5c85-bce4-103e7a914bd9', 1, 'ما الهلوسة (Hallucination) في الذكاء الاصطناعي؟', 'الخطورة أن الأسلوب الواثق يجعل الخطأ يبدو صحيحاً.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'efad8e23-01e5-50d9-bb56-16d6438c33ec';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('52ebb195-12d5-588c-9104-d4f0a3ab9ca1', 'efad8e23-01e5-50d9-bb56-16d6438c33ec', 1, 'إنتاج معلومة خاطئة أو مختلقة بأسلوب واثق', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('9e7743a4-422a-516a-881b-6a8c8f47ac70', 'efad8e23-01e5-50d9-bb56-16d6438c33ec', 2, 'تعطل الخادم أثناء الاستخدام', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3fd2d00b-b0d5-5db6-bf03-d9411d550f21', 'efad8e23-01e5-50d9-bb56-16d6438c33ec', 3, 'رفض النموذج الإجابة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('9d768c67-c69d-5fae-ae83-372077af705b', 'efad8e23-01e5-50d9-bb56-16d6438c33ec', 4, 'بطء في الاستجابة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('961758f2-9f68-50ea-97e6-a16459fa5685', '8f21535d-e213-5c85-bce4-103e7a914bd9', 2, 'ما أفضل تصرف عند الحصول على مرجع علمي من النموذج؟', 'النماذج قد تختلق مراجع، والتحقق المستقل هو الحل.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '961758f2-9f68-50ea-97e6-a16459fa5685';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('43a5a38a-8de8-5862-81e3-dab412c3de3f', '961758f2-9f68-50ea-97e6-a16459fa5685', 1, 'نسخه في بحثك مباشرة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('073daa00-a8e5-5186-830a-5971c1fe4407', '961758f2-9f68-50ea-97e6-a16459fa5685', 2, 'البحث عنه والتأكد من وجوده ومن محتواه قبل استخدامه', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('82acbea3-33a3-5ce1-b3e2-27761a2e5d17', '961758f2-9f68-50ea-97e6-a16459fa5685', 3, 'الاعتماد عليه لأنه مكتوب بشكل رسمي', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c720afe6-5092-5e79-b6fe-fa6c25c49c06', '961758f2-9f68-50ea-97e6-a16459fa5685', 4, 'سؤال النموذج نفسه إن كان صادقاً ثم الاكتفاء بجوابه', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('f532b2ac-3721-5c4a-9da9-d3ee413b1598', '8f21535d-e213-5c85-bce4-103e7a914bd9', 3, 'ماذا يعني تاريخ انتهاء المعرفة (Knowledge Cutoff)؟', 'للأحداث الحديثة استخدم أداة بحث أو زوّد النموذج بالمعلومة بنفسك.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'f532b2ac-3721-5c4a-9da9-d3ee413b1598';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('52f90abb-9a80-50d9-9754-39a0b13e8f1e', 'f532b2ac-3721-5c4a-9da9-d3ee413b1598', 1, 'النموذج لا يعرف بمعلوماته الداخلية ما حدث بعد انتهاء بيانات تدريبه', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('af4bfcdd-a9b0-5043-8a4d-542d729dc9c2', 'f532b2ac-3721-5c4a-9da9-d3ee413b1598', 2, 'تاريخ انتهاء اشتراكك', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('88e9cc48-6826-5d9b-9e2b-187928d4fd2a', 'f532b2ac-3721-5c4a-9da9-d3ee413b1598', 3, 'آخر مرة حُدّث فيها التطبيق', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('57c40de8-b700-547a-b1b5-4c3a89fe33d8', 'f532b2ac-3721-5c4a-9da9-d3ee413b1598', 4, 'أنه لا يستطيع الكتابة بعد ذلك التاريخ', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('c94bfa97-aa78-533c-9065-881549cac2b8', '1793eb07-97cc-5d99-8515-ec310ec52822', 'using-ai-safely', 'الاستخدام الآمن والمسؤول', 'Using AI Safely and Responsibly', '## الخصوصية أولاً (Privacy)

ما تكتبه في أداة ذكاء اصطناعي قد يُعالج على خوادم الشركة المزودة، وقد يُخزن أو يُستخدم وفق سياساتها. لذلك:

- لا تُدخل **كلمات مرور** أو أرقام بطاقات أو رموز التحقق.
- لا تُدخل بيانات شخصية حساسة لك أو لغيرك (هوية، سجلات طبية، مالية) إلا إذا كانت الأداة مصرَّحاً بها وتفهم سياستها.
- لا تُدخل أسرار العمل أو بيانات العملاء دون إذن جهة عملك.
- راجع إعدادات الخصوصية وخيارات استخدام بياناتك في التدريب.

## تقليل البيانات (Data Minimization)

أعطِ الأداة أقل ما يلزم. يمكنك حذف الأسماء أو استبدالها برموز قبل إرسال النص.

## الإنسان في الحلقة (Human in the Loop)

أنت المسؤول عن النتيجة النهائية. راجع المخرجات قبل إرسالها أو نشرها أو تنفيذها، وخاصة ما يتعلق بالآخرين.

## الشفافية

أفصح عن استخدام الذكاء الاصطناعي حين تشترط الجهة أو القانون ذلك، أو حين يكون الإخفاء مضللاً.', 8, 5) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'c94bfa97-aa78-533c-9065-881549cac2b8';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('c94bfa97-aa78-533c-9065-881549cac2b8' AS UUID), id FROM glossary_terms WHERE term_en = 'Privacy';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('c94bfa97-aa78-533c-9065-881549cac2b8' AS UUID), id FROM glossary_terms WHERE term_en = 'Data Minimization';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('c94bfa97-aa78-533c-9065-881549cac2b8' AS UUID), id FROM glossary_terms WHERE term_en = 'Human in the Loop';
INSERT INTO quizzes (id, lesson_id) VALUES ('3ccf81db-9e3e-50e3-b91d-cf32498d0599', 'c94bfa97-aa78-533c-9065-881549cac2b8') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('835296c0-ca09-5981-bfa3-e410f2024b48', '3ccf81db-9e3e-50e3-b91d-cf32498d0599', 1, 'أي من المعلومات التالية يجب ألا تُدخلها في أداة ذكاء اصطناعي عامة؟', 'كلمات المرور وبيانات الدفع لا تُشارك أبداً.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '835296c0-ca09-5981-bfa3-e410f2024b48';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('20cec9bd-8ae2-5aaa-8a63-7f025c83d5ec', '835296c0-ca09-5981-bfa3-e410f2024b48', 1, 'كلمة مرور حسابك المصرفي', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('faa8a9cf-4c2c-5354-9cb5-0a929b588deb', '835296c0-ca09-5981-bfa3-e410f2024b48', 2, 'سؤال عن مفهوم علمي عام', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('507c5d42-f74b-5078-bfcb-6d1f0663ea25', '835296c0-ca09-5981-bfa3-e410f2024b48', 3, 'طلب تلخيص نص منشور علناً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('cafa6109-3c76-5d48-8026-4cbb6229a784', '835296c0-ca09-5981-bfa3-e410f2024b48', 4, 'فكرة لعنوان مقال', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('f53923cb-97ac-5e58-ae7a-8876fb7670a5', '3ccf81db-9e3e-50e3-b91d-cf32498d0599', 2, 'ما المقصود بتقليل البيانات (Data Minimization)؟', 'كلما قلّت البيانات المرسلة قلّت مخاطر التسرب.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'f53923cb-97ac-5e58-ae7a-8876fb7670a5';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('cb194f5e-5233-5769-b5bf-ecfda90d1eca', 'f53923cb-97ac-5e58-ae7a-8876fb7670a5', 1, 'ضغط الملفات قبل رفعها', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('361a06cb-9897-5742-b9b3-5b751c6c1734', 'f53923cb-97ac-5e58-ae7a-8876fb7670a5', 2, 'إرسال أقل قدر من البيانات اللازم لإنجاز المهمة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b030fe20-5591-5f0e-ae36-e090c3c8f0e8', 'f53923cb-97ac-5e58-ae7a-8876fb7670a5', 3, 'حذف المحادثة بعد كل رسالة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('689fa316-6bbf-58bd-b520-9e5e735b90f3', 'f53923cb-97ac-5e58-ae7a-8876fb7670a5', 4, 'استخدام أكثر من أداة في وقت واحد', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('51edf12a-f637-526f-987c-d9bd06fa75a1', '3ccf81db-9e3e-50e3-b91d-cf32498d0599', 3, 'لماذا نقول إن الإنسان في الحلقة (Human in the Loop) مهم؟', 'المراجعة البشرية تكشف الأخطاء قبل أن تصل إلى الآخرين.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '51edf12a-f637-526f-987c-d9bd06fa75a1';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d1d27816-43b1-5b69-b1e4-3a6ce0c120c4', '51edf12a-f637-526f-987c-d9bd06fa75a1', 1, 'لأن النموذج لا يعمل بدون ضغط زر', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('225c9e87-266d-56e0-a313-a2928eb29949', '51edf12a-f637-526f-987c-d9bd06fa75a1', 2, 'لأن المسؤولية عن النتيجة النهائية تبقى على الإنسان الذي يراجعها', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('06295577-929d-5cba-b663-14c5f34be346', '51edf12a-f637-526f-987c-d9bd06fa75a1', 3, 'لتسريع الاستجابة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1128538f-660b-5b57-8259-e60294a6b822', '51edf12a-f637-526f-987c-d9bd06fa75a1', 4, 'لأنه يخفض تكلفة الاستخدام', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;

-- ---------- دورة: prompt-engineering ----------
INSERT INTO courses (id, slug, title_ar, title_en, description_ar, description_en, level, category, position) VALUES ('5712160a-cb17-5f61-b009-b0d689b9d04c', 'prompt-engineering', 'هندسة الأوامر', 'Prompt Engineering', 'تعلّم كتابة الأوامر (Prompts) بوضوح لتحصل على نتائج أدق: البنية، والأمثلة، والمخرجات المنظمة، والتحسين المتكرر.', 'Learn to write clear prompts: structure, examples, structured output, and iterative improvement.', 'beginner', 'prompting', 2) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, description_ar = EXCLUDED.description_ar, description_en = EXCLUDED.description_en, level = EXCLUDED.level, category = EXCLUDED.category, position = EXCLUDED.position, updated_at = now();
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('fbe1fca4-f35d-5c56-89a6-cb71a2dc60a2', '5712160a-cb17-5f61-b009-b0d689b9d04c', 'prompt-anatomy', 'تشريح الأمر الجيد', 'Anatomy of a Good Prompt', '## ما هو الأمر (Prompt)؟

**الأمر (Prompt)** هو النص الذي تعطيه للنموذج. و**هندسة الأوامر (Prompt Engineering)** هي ممارسة صياغته بحيث تحصل على مخرجات مفيدة ومتسقة.

النموذج لا يقرأ أفكارك؛ كلما كان الطلب أوضح كانت النتيجة أقرب لما تريد.

## العناصر الخمسة

1. **الدور (Role):** من يجب أن يكون النموذج؟ مثل "أنت محرر لغوي". وتسمى هذه الطريقة **تحديد الدور (Role Prompting)**.
2. **المهمة (Task):** ماذا تريد بالتحديد؟
3. **السياق (Context):** معلومات الخلفية اللازمة.
4. **القيود (Constraints):** الطول، النبرة، ما يُتجنب.
5. **الصيغة (Format):** شكل المخرجات: قائمة، جدول، فقرتان.

## مقارنة

**ضعيف:** "اكتب عن القهوة."

**أفضل:** "أنت كاتب محتوى. اكتب مقالاً من 150 كلمة لمدونة صحية عن فوائد القهوة ومحاذيرها لعامة القراء، بنبرة ودية، وانتهِ بنصيحة واحدة عملية."

لا يلزم أن تحتوي كل رسالة العناصر الخمسة، لكن اسأل نفسك: ما الذي سيحتاج شخص ذكي لا يعرفني إلى معرفته لينفذ هذا الطلب؟', 9, 1) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'fbe1fca4-f35d-5c56-89a6-cb71a2dc60a2';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('fbe1fca4-f35d-5c56-89a6-cb71a2dc60a2' AS UUID), id FROM glossary_terms WHERE term_en = 'Prompt';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('fbe1fca4-f35d-5c56-89a6-cb71a2dc60a2' AS UUID), id FROM glossary_terms WHERE term_en = 'Prompt Engineering';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('fbe1fca4-f35d-5c56-89a6-cb71a2dc60a2' AS UUID), id FROM glossary_terms WHERE term_en = 'Role Prompting';
INSERT INTO quizzes (id, lesson_id) VALUES ('0924ce25-b034-57d7-9057-ebcc3cc75f7e', 'fbe1fca4-f35d-5c56-89a6-cb71a2dc60a2') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('3f69d2da-1c4b-5022-a4c3-9238103b6a30', '0924ce25-b034-57d7-9057-ebcc3cc75f7e', 1, 'ما أفضل وصف لهندسة الأوامر (Prompt Engineering)؟', 'هي مهارة صياغة وتجريب للتعليمات، لا تتطلب تعديل النموذج نفسه.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '3f69d2da-1c4b-5022-a4c3-9238103b6a30';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3d598dbe-4f24-54ff-9726-98dd5b7b18ae', '3f69d2da-1c4b-5022-a4c3-9238103b6a30', 1, 'صياغة الطلبات بوضوح لتحسين جودة المخرجات', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f4b7a5e0-abc5-56ab-a394-a4b4bdc9f920', '3f69d2da-1c4b-5022-a4c3-9238103b6a30', 2, 'اختراق النماذج لتغيير سلوكها', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('651985f5-e693-5b7b-b341-13035d32cec7', '3f69d2da-1c4b-5022-a4c3-9238103b6a30', 3, 'تدريب نموذج جديد من الصفر', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e5b06101-2314-546b-b43b-54229c34330a', '3f69d2da-1c4b-5022-a4c3-9238103b6a30', 4, 'برمجة واجهات المستخدم', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('78f309bb-0780-5203-a145-114f915a6097', '0924ce25-b034-57d7-9057-ebcc3cc75f7e', 2, 'أي من العناصر التالية يحدد شكل الإجابة المطلوب؟', 'الصيغة تحدد هل تريد قائمة أو جدولاً أو فقرات أو غير ذلك.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '78f309bb-0780-5203-a145-114f915a6097';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('29947516-2505-5d3f-b536-359bf4a8c5cd', '78f309bb-0780-5203-a145-114f915a6097', 1, 'الدور (Role)', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('9944ea43-320c-5290-a80b-d034e7c1717c', '78f309bb-0780-5203-a145-114f915a6097', 2, 'السياق (Context)', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('216999a5-6c2b-5c5f-96b2-aaf043e1d4d7', '78f309bb-0780-5203-a145-114f915a6097', 3, 'درجة الحرارة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4828a90d-4b3e-599c-b37f-84578b6cf1a3', '78f309bb-0780-5203-a145-114f915a6097', 4, 'الصيغة (Format)', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('ba002c17-b538-526f-bb19-eee5e63927d8', '0924ce25-b034-57d7-9057-ebcc3cc75f7e', 3, 'أي طلب هو الأوضح؟', 'الطلب الواضح يحدد المهمة والجمهور والشكل والقيود.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'ba002c17-b538-526f-bb19-eee5e63927d8';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('17e5601d-c1ec-575e-ab85-b2069b313e7b', 'ba002c17-b538-526f-bb19-eee5e63927d8', 1, '"لخّص النص التالي في ثلاث نقاط لمدير غير تقني، بدون مصطلحات معقدة"', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('be49c303-3614-590a-904d-ea2282c42513', 'ba002c17-b538-526f-bb19-eee5e63927d8', 2, '"لخّص هذا"', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b7bf7183-2599-520c-8561-03b7e5680a3c', 'ba002c17-b538-526f-bb19-eee5e63927d8', 3, '"ساعدني في العمل"', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d2423f06-145e-50f3-88b9-71a90357d998', 'ba002c17-b538-526f-bb19-eee5e63927d8', 4, '"اكتب شيئاً جيداً"', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('7c76de37-3297-518c-ab45-eb25209132b2', '5712160a-cb17-5f61-b009-b0d689b9d04c', 'context-and-examples', 'السياق والتعلم بالأمثلة', 'Context and Few-Shot Examples', '## أعطِ السياق

النموذج لا يعرف جمهورك ولا هدفك ولا ما جرّبته سابقاً. اذكر: لمن الناتج؟ ما الهدف؟ ما المتاح لديك؟ ما الذي لا تريده؟

## الأمر بلا أمثلة والأمر بأمثلة

- **الطلب المباشر (Zero-Shot Prompting):** تطلب المهمة دون أي مثال.
- **التعلم بالأمثلة (Few-Shot Prompting):** تضع مثالاً أو أكثر على المدخل والمخرج المطلوب، فيقلّد النموذج النمط.

**مثال Few-Shot لتصنيف المشاعر:**

```
الجملة: الخدمة كانت رائعة -> إيجابي
الجملة: وصل الطلب متأخراً وتالفاً -> سلبي
الجملة: المنتج مقبول -> 
```

الأمثلة مفيدة خاصة عندما يصعب وصف الصيغة بالكلمات. اجعلها **متنوعة وصحيحة**، لأن النموذج يتبع أخطاءها أيضاً.

## افصل التعليمات عن البيانات

استخدم **فواصل (Delimiters)** مثل ثلاث علامات اقتباس أو أقسام مسماة، لتوضح أين ينتهي طلبك وأين يبدأ النص الذي تريد معالجته:

```
لخّص النص بين العلامتين في جملتين.
"""
... النص هنا ...
"""
```

هذا يقلل الالتباس، ويفيد أيضاً في التعامل مع النصوص غير الموثوقة كما سترى في الدروس المتقدمة.', 10, 2) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '7c76de37-3297-518c-ab45-eb25209132b2';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('7c76de37-3297-518c-ab45-eb25209132b2' AS UUID), id FROM glossary_terms WHERE term_en = 'Zero-Shot Prompting';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('7c76de37-3297-518c-ab45-eb25209132b2' AS UUID), id FROM glossary_terms WHERE term_en = 'Few-Shot Prompting';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('7c76de37-3297-518c-ab45-eb25209132b2' AS UUID), id FROM glossary_terms WHERE term_en = 'Delimiter';
INSERT INTO quizzes (id, lesson_id) VALUES ('3a4e0892-5ceb-5557-97ea-ed056fddc1a5', '7c76de37-3297-518c-ab45-eb25209132b2') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('816b13b3-dcdb-5fa7-b6ab-a849979b2c22', '3a4e0892-5ceb-5557-97ea-ed056fddc1a5', 1, 'ما الـ Few-Shot Prompting؟', 'الأمثلة داخل الأمر نفسه توجه النموذج دون تغيير أوزانه.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '816b13b3-dcdb-5fa7-b6ab-a849979b2c22';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ca9ad992-606a-5798-bd87-968285435a4e', '816b13b3-dcdb-5fa7-b6ab-a849979b2c22', 1, 'طلب المهمة بدون أي توضيح', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e3561017-e2c4-55e7-ba69-bc1f2f18044a', '816b13b3-dcdb-5fa7-b6ab-a849979b2c22', 2, 'تقليل عدد الرموز المسموح بها', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('62e37b1a-e1f3-5dad-b8e4-22fc2a6e8eed', '816b13b3-dcdb-5fa7-b6ab-a849979b2c22', 3, 'إعطاء النموذج مثالاً أو أكثر على الشكل المطلوب قبل المهمة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6d424b68-7f17-51e2-929d-76f9d31c20c1', '816b13b3-dcdb-5fa7-b6ab-a849979b2c22', 4, 'إعادة تدريب النموذج على أمثلتك', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('c5bbe84a-b548-5825-bcf5-095b97bbe887', '3a4e0892-5ceb-5557-97ea-ed056fddc1a5', 2, 'لماذا نستخدم الفواصل (Delimiters)؟', 'الفصل الواضح بين الأجزاء يجعل المقصود أسهل فهماً.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'c5bbe84a-b548-5825-bcf5-095b97bbe887';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('af9dbd7a-35bd-5cd8-92a3-c2a820899b17', 'c5bbe84a-b548-5825-bcf5-095b97bbe887', 1, 'لتسريع النموذج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('97378135-dc46-5a18-a9d1-22e0b942bd9b', 'c5bbe84a-b548-5825-bcf5-095b97bbe887', 2, 'لأن النموذج يرفض النص بدونها', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1967f9de-60e7-5b11-a752-64f23acd2035', 'c5bbe84a-b548-5825-bcf5-095b97bbe887', 3, 'لتغيير لغة الإجابة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('942575e5-eff8-56f6-beff-a1ba3199736d', 'c5bbe84a-b548-5825-bcf5-095b97bbe887', 4, 'لفصل التعليمات عن النص المراد معالجته وتقليل الالتباس', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('a42a0315-6734-54a7-949a-9ecc82beb783', '3a4e0892-5ceb-5557-97ea-ed056fddc1a5', 3, 'ماذا يحدث إذا كانت أمثلتك في Few-Shot تحتوي أخطاء؟', 'جودة الأمثلة تنعكس على جودة المخرجات.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'a42a0315-6734-54a7-949a-9ecc82beb783';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('9f1fa6bc-421c-55a4-bfce-209479e7e96d', 'a42a0315-6734-54a7-949a-9ecc82beb783', 1, 'يصححها النموذج دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('528ce06c-62ea-5940-b54a-9c61e9625a29', 'a42a0315-6734-54a7-949a-9ecc82beb783', 2, 'يتجاهلها تماماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7758f50b-6764-57c1-a46a-6570d5f51140', 'a42a0315-6734-54a7-949a-9ecc82beb783', 3, 'يتوقف عن الإجابة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7c5c3855-962c-5133-90ff-fd7ec8784ba6', 'a42a0315-6734-54a7-949a-9ecc82beb783', 4, 'قد يكرر النموذج الأخطاء لأنه يقلد النمط', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('ea10e18b-98d5-54ff-8fdc-05db651df5a3', '5712160a-cb17-5f61-b009-b0d689b9d04c', 'structured-output', 'المخرجات المنظمة', 'Structured Output', '## لماذا المخرجات المنظمة؟

عندما تريد استخدام النتيجة في جدول أو برنامج، تحتاج **مخرجات منظمة (Structured Output)** بصيغة ثابتة، مثل **JSON** أو جدول Markdown أو قائمة مرقمة.

## كيف تطلبها؟

1. حدّد الصيغة صراحةً.
2. أعطِ **مخططاً (Schema)**: أسماء الحقول وأنواعها.
3. اطلب "المخرجات فقط بلا شرح" عندما يُقرأ الناتج برمجياً.
4. أعطِ مثالاً واحداً على الأقل.

**مثال:**

```
استخرج من الرسالة التالية: الاسم، التاريخ، المبلغ.
أعد النتيجة كـ JSON فقط بالحقول: name (نص)، date (YYYY-MM-DD)، amount (رقم).
إذا غاب حقل فاجعل قيمته null.
```

## احذر

- لا تفترض أن النتيجة صالحة دائماً؛ **تحقق منها برمجياً** (Validation) قبل استخدامها.
- النموذج قد يضيف نصاً خارج JSON أو يغيّر اسم حقل.
- بعض الواجهات البرمجية توفر ميزات تفرض مخططاً على المخرجات، وهي أوثق من الاعتماد على الصياغة وحدها. راجع وثائق المزوّد الذي تستخدمه.', 9, 3) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'ea10e18b-98d5-54ff-8fdc-05db651df5a3';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('ea10e18b-98d5-54ff-8fdc-05db651df5a3' AS UUID), id FROM glossary_terms WHERE term_en = 'Structured Output';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('ea10e18b-98d5-54ff-8fdc-05db651df5a3' AS UUID), id FROM glossary_terms WHERE term_en = 'JSON';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('ea10e18b-98d5-54ff-8fdc-05db651df5a3' AS UUID), id FROM glossary_terms WHERE term_en = 'Schema';
INSERT INTO quizzes (id, lesson_id) VALUES ('670eb7ef-ea59-589d-8566-4651fbe8f234', 'ea10e18b-98d5-54ff-8fdc-05db651df5a3') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('d883a8ad-7b57-5bde-b491-0a3822287411', '670eb7ef-ea59-589d-8566-4651fbe8f234', 1, 'ما فائدة تحديد Schema في طلبك؟', 'المخطط يقلل التباين في الشكل، لكنه لا يضمن صحة القيم.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'd883a8ad-7b57-5bde-b491-0a3822287411';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5726f2ef-4b71-5c22-b69b-7b06b26fa0bd', 'd883a8ad-7b57-5bde-b491-0a3822287411', 1, 'تقليل تكلفة الاستخدام دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('078285d2-e079-576e-949b-620c7f5407b4', 'd883a8ad-7b57-5bde-b491-0a3822287411', 2, 'تحديد أسماء الحقول وأنواعها ليكون الناتج متسقاً', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c5e0b46e-1da2-59ce-af8c-7f74546d36dd', 'd883a8ad-7b57-5bde-b491-0a3822287411', 3, 'منع الهلوسة تماماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b2bdddac-fb3b-59ec-927d-0c759693cdda', 'd883a8ad-7b57-5bde-b491-0a3822287411', 4, 'جعل النموذج أكثر إبداعاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('08eda21c-47bd-5ccb-98ea-7cdbe7455745', '670eb7ef-ea59-589d-8566-4651fbe8f234', 2, 'ماذا تفعل بعد استلام JSON من النموذج في تطبيقك؟', 'التحقق البرمجي يحمي التطبيق من مخرجات مشوهة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '08eda21c-47bd-5ccb-98ea-7cdbe7455745';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('63fbad31-2bb8-5ae9-a6c7-5ff166031270', '08eda21c-47bd-5ccb-98ea-7cdbe7455745', 1, 'تستخدمه مباشرة لأنه صحيح دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6d236bc7-2161-5ebc-aa03-811a78445f0f', '08eda21c-47bd-5ccb-98ea-7cdbe7455745', 2, 'تتحقق منه برمجياً قبل الاستخدام', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('fa912d77-d924-5a88-bf78-cd3024407600', '08eda21c-47bd-5ccb-98ea-7cdbe7455745', 3, 'تطلب من النموذج أن يقسم أنه صحيح', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ed457af4-60b9-529f-b9c8-e1602dd85e12', '08eda21c-47bd-5ccb-98ea-7cdbe7455745', 4, 'تحذف الحقول الاختيارية', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('35188f91-2464-5eef-8a66-fabc42b1df76', '670eb7ef-ea59-589d-8566-4651fbe8f234', 3, 'متى تطلب "المخرجات فقط بلا شرح"؟', 'النص الإضافي قد يكسر المعالجة البرمجية.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '35188f91-2464-5eef-8a66-fabc42b1df76';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4b41d2e7-ed85-52ef-95d5-9a40a9472c1c', '35188f91-2464-5eef-8a66-fabc42b1df76', 1, 'عندما تريد إجابة أطول', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('24abe7d2-1205-5e49-8461-87b764951444', '35188f91-2464-5eef-8a66-fabc42b1df76', 2, 'عندما تحتاج مبررات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b31b9783-e61d-5507-86dd-d71e5b3ce4de', '35188f91-2464-5eef-8a66-fabc42b1df76', 3, 'عندما سيعالج برنامج الناتج مباشرة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('35b101b1-c5aa-5fde-ba56-82f3f2aa64eb', '35188f91-2464-5eef-8a66-fabc42b1df76', 4, 'عندما تتحدث مع صديق', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('18866bdd-f2f3-5390-80c6-e20c037f0c42', '5712160a-cb17-5f61-b009-b0d689b9d04c', 'iterate-and-verify', 'التحسين المتكرر والتحقق', 'Iterating and Verifying', '## الأمر الأول نادراً ما يكون الأخير

**التحسين المتكرر (Iteration)** جزء طبيعي من العمل: جرّب، لاحظ ما ينقص، عدّل الأمر، أعد التجربة.

## أساليب فعالة

- **حدّد ما أعجبك وما لم يعجبك:** "احتفظ بالفقرة الثانية، واجعل النبرة أكثر رسمية، واحذف الأمثلة الرياضية."
- **اطلب بدائل:** "أعطني ثلاث صيغ مختلفة."
- **اطلب النقد الذاتي:** "راجع إجابتك السابقة وأبرز نقاط ضعفها."
- **قسّم المهام الكبيرة:** خطوة بعد خطوة أفضل من طلب واحد ضخم.
- **ابدأ محادثة جديدة** إذا تلوث السياق بتعليمات متضاربة.

## التفكير المتسلسل (Chain of Thought)

يفيد في المسائل متعددة الخطوات أن تطلب من النموذج **شرح خطواته** أو تقسيم المسألة. لكن لا تعتبر الشرح الطويل دليلاً على صحة النتيجة؛ قد تكون الخطوات مقنعة وخاطئة.

## التحقق (Verification)

بعد كل تحسين، تحقق من الحقائق والأرقام والمصادر بنفسك أو بأداة مستقلة. عند المهام المتكررة، احتفظ بمجموعة صغيرة من الأمثلة تجرب عليها كل تعديل في الأمر.', 9, 4) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '18866bdd-f2f3-5390-80c6-e20c037f0c42';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('18866bdd-f2f3-5390-80c6-e20c037f0c42' AS UUID), id FROM glossary_terms WHERE term_en = 'Iteration';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('18866bdd-f2f3-5390-80c6-e20c037f0c42' AS UUID), id FROM glossary_terms WHERE term_en = 'Chain of Thought';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('18866bdd-f2f3-5390-80c6-e20c037f0c42' AS UUID), id FROM glossary_terms WHERE term_en = 'Verification';
INSERT INTO quizzes (id, lesson_id) VALUES ('7c72e7a9-02e3-5d4e-956a-b3ed39fcdc79', '18866bdd-f2f3-5390-80c6-e20c037f0c42') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('e3a0c30b-de87-58f6-aa56-9cbac0f14efe', '7c72e7a9-02e3-5d4e-956a-b3ed39fcdc79', 1, 'أي تعليمات تحسين أفضل؟', 'التعليمات المحددة تقود إلى تعديلات أدق.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'e3a0c30b-de87-58f6-aa56-9cbac0f14efe';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('9e9e63c2-14f9-5aea-8c78-dc03f48af789', 'e3a0c30b-de87-58f6-aa56-9cbac0f14efe', 1, '"غيّره"', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b4990cf9-2382-53f6-a4d9-526bdf7337bd', 'e3a0c30b-de87-58f6-aa56-9cbac0f14efe', 2, '"ليس جيداً، أعد"', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d06fe6cb-c6ad-59f7-a5b2-1f0ee324759f', 'e3a0c30b-de87-58f6-aa56-9cbac0f14efe', 3, '"احتفظ بالمقدمة، واختصر الفقرة الثانية إلى جملتين، واجعل النبرة أكثر رسمية"', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4bbc7599-374c-58c4-9e7c-6a6cb2ef1e71', 'e3a0c30b-de87-58f6-aa56-9cbac0f14efe', 4, '"اجعله أحسن"', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('205112de-9563-5783-9d16-9fc2b3652e75', '7c72e7a9-02e3-5d4e-956a-b3ed39fcdc79', 2, 'هل يثبت الشرح التفصيلي صحة إجابة النموذج؟', 'الشرح يساعد على الفهم والمراجعة، لكنه ليس ضماناً.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '205112de-9563-5783-9d16-9fc2b3652e75';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6f75a5ef-4ff8-506c-aac2-dba72ba0af1a', '205112de-9563-5783-9d16-9fc2b3652e75', 1, 'نعم، دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('30829ddf-29b7-5f49-a668-3742312e7919', '205112de-9563-5783-9d16-9fc2b3652e75', 2, 'لا، فقد تبدو الخطوات منطقية وتكون النتيجة خاطئة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('104b8e86-d07a-5ea2-995d-aeb64f04b132', '205112de-9563-5783-9d16-9fc2b3652e75', 3, 'نعم إذا كان بالعربية', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1093332d-3779-5141-bf9e-65ceb68b42ba', '205112de-9563-5783-9d16-9fc2b3652e75', 4, 'نعم إذا كان طويلاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('a5eb6413-9ca7-5332-a2df-7bf7e2063b2e', '7c72e7a9-02e3-5d4e-956a-b3ed39fcdc79', 3, 'متى يكون من الأفضل بدء محادثة جديدة؟', 'المحادثة النظيفة تعطي النموذج سياقاً أوضح.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'a5eb6413-9ca7-5332-a2df-7bf7e2063b2e';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5e84cde1-4375-5345-8201-3e94e3056da8', 'a5eb6413-9ca7-5332-a2df-7bf7e2063b2e', 1, 'عند كل رسالة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5e2c553e-da76-5fca-a215-8ef39636df7c', 'a5eb6413-9ca7-5332-a2df-7bf7e2063b2e', 2, 'لا يُنصح بذلك أبداً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('76f415a9-136c-54bf-b0c0-3ac87d6e6d1f', 'a5eb6413-9ca7-5332-a2df-7bf7e2063b2e', 3, 'عندما يتراكم في المحادثة سياق مضلل أو تعليمات متضاربة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('860772c7-55a1-5e79-8b57-bc9506c71246', 'a5eb6413-9ca7-5332-a2df-7bf7e2063b2e', 4, 'عندما تكتب بالعربية', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('cae0d262-9808-56d8-90f4-ce0671b9a5ff', '5712160a-cb17-5f61-b009-b0d689b9d04c', 'system-prompts-and-mistakes', 'تعليمات النظام والأخطاء الشائعة', 'System Prompts and Common Mistakes', '## تعليمات النظام (System Prompt)

في كثير من الواجهات والتطبيقات هناك نوعان من النصوص:

- **تعليمات النظام (System Prompt):** تعليمات ثابتة تحدد دور النموذج وأسلوبه وحدوده طوال المحادثة.
- **رسالة المستخدم (User Message):** الطلب المتغير في كل مرة.

مثال لتعليمات نظام: "أنت مساعد تعليمي يشرح بالعربية مع ذكر المصطلح الإنجليزي بين قوسين، ولا يقدم نصائح طبية."

## أخطاء شائعة

1. **الغموض:** طلب بلا هدف أو جمهور.
2. **تكديس المهام:** عشر مهام في رسالة واحدة تُضعف الجودة.
3. **تعليمات متناقضة:** "اختصر" مع "اشرح بالتفصيل".
4. **إهمال الجمهور:** نفس الشرح لطفل ولخبير.
5. **الاعتماد دون مراجعة:** اعتبار أول إجابة نهائية.
6. **وضع بيانات حساسة** في الأمر.

## تنبيه أمني

إذا كان تطبيقك يمرر نصاً من مصدر خارجي (صفحة ويب، رسالة بريد) إلى النموذج، فقد يحتوي تعليمات خبيثة تحاول تغيير سلوكه، وهو ما يسمى **حقن الأوامر (Prompt Injection)**. سنتناوله بالتفصيل في دورة البناء بالنماذج اللغوية.', 9, 5) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'cae0d262-9808-56d8-90f4-ce0671b9a5ff';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('cae0d262-9808-56d8-90f4-ce0671b9a5ff' AS UUID), id FROM glossary_terms WHERE term_en = 'System Prompt';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('cae0d262-9808-56d8-90f4-ce0671b9a5ff' AS UUID), id FROM glossary_terms WHERE term_en = 'Prompt Injection';
INSERT INTO quizzes (id, lesson_id) VALUES ('d7a04725-b5cf-5fbb-ab47-651f1bb41ec4', 'cae0d262-9808-56d8-90f4-ce0671b9a5ff') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('255c5bb1-866b-5260-814f-177933b17384', 'd7a04725-b5cf-5fbb-ab47-651f1bb41ec4', 1, 'ما وظيفة تعليمات النظام (System Prompt)؟', 'تعليمات النظام إطار ثابت يوجّه سلوك النموذج.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '255c5bb1-866b-5260-814f-177933b17384';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('cf8a6f43-ef47-5396-b940-60f813415b74', '255c5bb1-866b-5260-814f-177933b17384', 1, 'تحديد دور النموذج وأسلوبه وحدوده طوال المحادثة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('fc0aed5b-8a36-57cb-b6ae-57d63fdfb403', '255c5bb1-866b-5260-814f-177933b17384', 2, 'تحديث نظام تشغيل الجهاز', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a74d91f7-a3ce-5e68-82ce-4a2941cac041', '255c5bb1-866b-5260-814f-177933b17384', 3, 'حفظ كلمات المرور', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5d9841cc-d683-5293-9336-1e0b1a4cc0ff', '255c5bb1-866b-5260-814f-177933b17384', 4, 'تسريع الإنترنت', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('d44c9d8c-fe07-5cb1-8bbd-4a19738abbe2', 'd7a04725-b5cf-5fbb-ab47-651f1bb41ec4', 2, 'أي من التالي خطأ شائع في كتابة الأوامر؟', 'تقسيم المهام يعطي نتائج أفضل من تكديسها.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'd44c9d8c-fe07-5cb1-8bbd-4a19738abbe2';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3ff4ea0f-7914-5d24-a350-632bb640aee8', 'd44c9d8c-fe07-5cb1-8bbd-4a19738abbe2', 1, 'تحديد الجمهور', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2bd78a06-c439-5adf-98fe-720e5b688ad2', 'd44c9d8c-fe07-5cb1-8bbd-4a19738abbe2', 2, 'ذكر القيود', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('178423ba-4018-5faf-bb87-67815fc3a858', 'd44c9d8c-fe07-5cb1-8bbd-4a19738abbe2', 3, 'وضع عشر مهام مختلفة في رسالة واحدة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7f68d462-2ec9-5fd3-aa8e-78708fd3d551', 'd44c9d8c-fe07-5cb1-8bbd-4a19738abbe2', 4, 'طلب صيغة محددة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('69e5ac90-f490-5cc6-886c-f1fc741d9fd4', 'd7a04725-b5cf-5fbb-ab47-651f1bb41ec4', 3, 'ما حقن الأوامر (Prompt Injection)؟', 'هو هجوم يستغل أن النموذج قد يعامل نصوصاً غير موثوقة كتعليمات.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '69e5ac90-f490-5cc6-886c-f1fc741d9fd4';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('fb358dcd-b8da-52b6-a8d6-b4c2872dd76b', '69e5ac90-f490-5cc6-886c-f1fc741d9fd4', 1, 'نص يحاول تغيير تعليمات النموذج أو سلوكه، وقد يأتي من محتوى خارجي', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('0e1c3b38-766e-5510-81a5-55747958cfb6', '69e5ac90-f490-5cc6-886c-f1fc741d9fd4', 2, 'طريقة لتسريع التدريب', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('afbaeaad-8626-5747-b20c-00cff5d7ad09', '69e5ac90-f490-5cc6-886c-f1fc741d9fd4', 3, 'أسلوب لتحسين الإجابات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('82ce51af-c6ea-5b05-8f51-8870b15b05d0', '69e5ac90-f490-5cc6-886c-f1fc741d9fd4', 4, 'إعداد لدرجة الحرارة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;

-- ---------- دورة: ai-productivity ----------
INSERT INTO courses (id, slug, title_ar, title_en, description_ar, description_en, level, category, position) VALUES ('ea4dbf7e-fb0e-5d8e-bb84-14f211484a9b', 'ai-productivity', 'الذكاء الاصطناعي للإنتاجية', 'AI for Productivity', 'استخدم الذكاء الاصطناعي في الكتابة والبحث وتحليل البيانات والتعلم بطريقة عملية وآمنة توفر وقتك دون التضحية بالجودة.', 'Use AI practically and safely for writing, research, data work and learning.', 'beginner', 'productivity', 3) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, description_ar = EXCLUDED.description_ar, description_en = EXCLUDED.description_en, level = EXCLUDED.level, category = EXCLUDED.category, position = EXCLUDED.position, updated_at = now();
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('b68ce3e0-bd5a-5fb6-a351-4d38848ea3ec', 'ea4dbf7e-fb0e-5d8e-bb84-14f211484a9b', 'writing-and-editing', 'الكتابة والتحرير', 'Writing and Editing with AI', '## أين يفيد؟

- كتابة **مسودة (Draft)** أولى تتجاوز بها الصفحة البيضاء.
- إعادة صياغة جملة أو فقرة.
- تغيير **النبرة (Tone)**: رسمية، ودية، مختصرة.
- تدقيق الإملاء والنحو، وتبسيط الأفكار المعقدة.
- اقتراح عناوين وبدائل.

## طريقة عمل مقترحة

1. أعطِ النموذج **أفكارك أنت** ونقاطك الرئيسية، لا مجرد عنوان.
2. حدد القارئ والهدف والطول والنبرة.
3. اطلب مسودة، ثم حسّنها بتعليمات محددة.
4. **أعد كتابتها بصوتك**: غيّر ما لا يشبهك، وأضف تجاربك وأمثلتك.
5. راجع الحقائق والأسماء والأرقام قبل النشر. وهذا هو مبدأ **الإنسان في الحلقة (Human in the Loop)**.

## تنبيهات

- لا تنشر نصاً لم تقرأه بتمعن.
- قد تبدو النصوص المولّدة عامة وبلا روح إن لم تضف إليها شيئاً.
- أفصح عن الاستعانة بالذكاء الاصطناعي حين تُطلب الشفافية، كما في بعض الجامعات والمؤسسات والنشر.', 8, 1) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'b68ce3e0-bd5a-5fb6-a351-4d38848ea3ec';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b68ce3e0-bd5a-5fb6-a351-4d38848ea3ec' AS UUID), id FROM glossary_terms WHERE term_en = 'Draft';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b68ce3e0-bd5a-5fb6-a351-4d38848ea3ec' AS UUID), id FROM glossary_terms WHERE term_en = 'Tone';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('b68ce3e0-bd5a-5fb6-a351-4d38848ea3ec' AS UUID), id FROM glossary_terms WHERE term_en = 'Human in the Loop';
INSERT INTO quizzes (id, lesson_id) VALUES ('c8ab28fc-b74f-5235-9f65-65fdd33fd5dc', 'b68ce3e0-bd5a-5fb6-a351-4d38848ea3ec') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('771b0ad2-274c-593b-a44a-ee117265c165', 'c8ab28fc-b74f-5235-9f65-65fdd33fd5dc', 1, 'ما أفضل نقطة بداية عند طلب مسودة مقال؟', 'كلما زادت مدخلاتك الأصلية كانت المسودة أقرب لما تقصد.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '771b0ad2-274c-593b-a44a-ee117265c165';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7bcad9ac-a689-5f4b-9790-a0e02dc4f6e0', '771b0ad2-274c-593b-a44a-ee117265c165', 1, 'كتابة العنوان فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('44f9b724-8485-5b03-a244-c25fb767b055', '771b0ad2-274c-593b-a44a-ee117265c165', 2, 'إعطاء النموذج أفكارك ونقاطك والجمهور والنبرة المطلوبة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('df53c7c5-7a7f-59e5-ba67-f50f254a20bd', '771b0ad2-274c-593b-a44a-ee117265c165', 3, 'ترك التفاصيل له بالكامل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('8bbab985-c177-5b8c-8702-f06116d9d2ca', '771b0ad2-274c-593b-a44a-ee117265c165', 4, 'نسخ مقال منشور وتغيير اسمه', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('0067799d-b689-57f9-a89e-2e4d2ebb4837', 'c8ab28fc-b74f-5235-9f65-65fdd33fd5dc', 2, 'ماذا تفعل بعد الحصول على المسودة؟', 'المراجعة تحفظ الجودة والمصداقية وتعطي النص هويتك.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '0067799d-b689-57f9-a89e-2e4d2ebb4837';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f9f1c16f-1e81-5d13-837e-2b4c48b0949c', '0067799d-b689-57f9-a89e-2e4d2ebb4837', 1, 'تنشرها فوراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('30fbcdca-919a-5d3e-a23a-2e001f64cd0f', '0067799d-b689-57f9-a89e-2e4d2ebb4837', 2, 'ترسلها دون قراءة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('df10dc43-b63f-5dd5-884f-0ca257e59be3', '0067799d-b689-57f9-a89e-2e4d2ebb4837', 3, 'تحذف كل ما فيها', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('72edd808-5452-5054-9be1-6affb1cba15f', '0067799d-b689-57f9-a89e-2e4d2ebb4837', 4, 'تراجعها وتعدلها بصوتك وتتحقق من الحقائق', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('7ca05713-0738-54a7-91df-440cede356d9', 'c8ab28fc-b74f-5235-9f65-65fdd33fd5dc', 3, 'متى يجب الإفصاح عن استخدام الذكاء الاصطناعي؟', 'الشفافية مطلوبة حسب السياق والقواعد التي تحكمه.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '7ca05713-0738-54a7-91df-440cede356d9';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1fe63fe9-1c25-5ce9-ac64-85f2328463fa', '7ca05713-0738-54a7-91df-440cede356d9', 1, 'لا يجب أبداً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('af6d7cec-9431-5ded-9d88-1a188baf9d18', '7ca05713-0738-54a7-91df-440cede356d9', 2, 'عندما تشترطه الجهة أو القانون أو يكون إخفاؤه مضللاً', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('49b25e6d-cc1f-5823-9847-57db95572db9', '7ca05713-0738-54a7-91df-440cede356d9', 3, 'دائماً في كل رسالة قصيرة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('68041863-8675-5076-b56b-ce372087819b', '7ca05713-0738-54a7-91df-440cede356d9', 4, 'فقط عند الاستخدام بالإنجليزية', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('0f21a285-56a6-56da-b1f3-46f902ba5003', 'ea4dbf7e-fb0e-5d8e-bb84-14f211484a9b', 'research-and-summarization', 'البحث والتلخيص', 'Research and Summarization', '## التلخيص (Summarization)

يستطيع النموذج تلخيص نص طويل أو مقارنة عدة نصوص إذا **زودته بالنص نفسه** ضمن نافذة السياق. اطلب شكلاً محدداً: "ثلاث نقاط"، "ملخص لمدير"، "الفروق بين المقالين".

## استخراج المعلومات

اطلب من النموذج استخراج نقاط محددة: التواريخ، الأطراف، الالتزامات، الأرقام. ثم **قارنها بالأصل**.

## البحث عن معلومات

- بدون أداة بحث، يعتمد النموذج على ما تعلمه، وقد تكون المعلومة قديمة أو خاطئة (الهلوسة – Hallucination).
- مع أداة بحث، تتحسن حداثة المعلومات، لكن يبقى عليك فحص **المصادر (Citations)**.

## قواعد البحث الآمن والتحقق (Verification)

1. اطلب المصادر وافتحها بنفسك.
2. تأكد أن الاقتباس موجود فعلاً في المصدر.
3. فضّل المصادر الأصلية: الأوراق العلمية والجهات الرسمية.
4. اطلب من النموذج أن يذكر **ما لا يعرفه** بدل التخمين.
5. للمعلومات الحرجة (صحة، قانون، مال) استشر مختصاً.', 10, 2) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '0f21a285-56a6-56da-b1f3-46f902ba5003';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('0f21a285-56a6-56da-b1f3-46f902ba5003' AS UUID), id FROM glossary_terms WHERE term_en = 'Summarization';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('0f21a285-56a6-56da-b1f3-46f902ba5003' AS UUID), id FROM glossary_terms WHERE term_en = 'Hallucination';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('0f21a285-56a6-56da-b1f3-46f902ba5003' AS UUID), id FROM glossary_terms WHERE term_en = 'Verification';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('0f21a285-56a6-56da-b1f3-46f902ba5003' AS UUID), id FROM glossary_terms WHERE term_en = 'Citation';
INSERT INTO quizzes (id, lesson_id) VALUES ('791b85c9-515c-5373-82c2-e29a5de65af6', '0f21a285-56a6-56da-b1f3-46f902ba5003') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('e26b0e66-7b44-5e61-83f8-6d57579f5ebc', '791b85c9-515c-5373-82c2-e29a5de65af6', 1, 'كيف تحصل على تلخيص موثوق لوثيقة؟', 'التلخيص من النص المقدَّم أدق من التخمين من الذاكرة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'e26b0e66-7b44-5e61-83f8-6d57579f5ebc';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e62c004f-555d-58a8-87fe-4a5d32f7b718', 'e26b0e66-7b44-5e61-83f8-6d57579f5ebc', 1, 'تعطيه نص الوثيقة نفسه وتطلب شكل التلخيص ثم تقارن بالأصل', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('cf71f999-da6f-56e1-bff1-2d49fc0517c8', 'e26b0e66-7b44-5e61-83f8-6d57579f5ebc', 2, 'تسأل النموذج عن اسم الوثيقة فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b323ff25-334f-51cf-b7b1-49b380dfe82b', 'e26b0e66-7b44-5e61-83f8-6d57579f5ebc', 3, 'تطلب منه تخمين المحتوى', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('02005812-ae9f-5006-b963-20a89c68b93d', 'e26b0e66-7b44-5e61-83f8-6d57579f5ebc', 4, 'تكتفي بالعنوان', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('ea42338b-95c7-5262-a61c-7ac5e79de89c', '791b85c9-515c-5373-82c2-e29a5de65af6', 2, 'ماذا تفعل مع مصادر يقترحها النموذج؟', 'قد يختلق النموذج مراجع تبدو حقيقية.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'ea42338b-95c7-5262-a61c-7ac5e79de89c';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('736a763f-1cb8-5950-9cdb-f80210e96a57', 'ea42338b-95c7-5262-a61c-7ac5e79de89c', 1, 'تفتحها وتتأكد من وجودها ومن صحة ما نُسب إليها', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a26728ee-5bb5-5598-993f-32fe21f5274d', 'ea42338b-95c7-5262-a61c-7ac5e79de89c', 2, 'تنسخها إلى بحثك مباشرة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c1419c64-f77e-5e84-94be-f1d52a5b01dd', 'ea42338b-95c7-5262-a61c-7ac5e79de89c', 3, 'تعتبرها صحيحة لأنها منسقة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('243ec4f8-0895-5c08-8e76-f78311996d11', 'ea42338b-95c7-5262-a61c-7ac5e79de89c', 4, 'تحذفها', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('f72e2cde-73a0-5aa5-9f42-94f4dd4ae8ab', '791b85c9-515c-5373-82c2-e29a5de65af6', 3, 'ما الأفضل عند وجود معلومة حرجة تتعلق بالصحة أو القانون؟', 'الذكاء الاصطناعي يساعد على الفهم، لكنه لا يحل محل المختص.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'f72e2cde-73a0-5aa5-9f42-94f4dd4ae8ab';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('88d89f08-bbbb-5d50-b860-aa614386ed43', 'f72e2cde-73a0-5aa5-9f42-94f4dd4ae8ab', 1, 'الاعتماد على أول إجابة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ae3bd409-e509-5938-b119-e930cdcf13a7', 'f72e2cde-73a0-5aa5-9f42-94f4dd4ae8ab', 2, 'طلب إجابة أطول فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a90f0ebb-5968-504a-9267-cba81c9c86cc', 'f72e2cde-73a0-5aa5-9f42-94f4dd4ae8ab', 3, 'تجاهل الموضوع', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2785ad1e-45e1-57ef-a5e0-f19667966e8d', 'f72e2cde-73a0-5aa5-9f42-94f4dd4ae8ab', 4, 'استخدام المصادر الرسمية واستشارة مختص', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('3ab956d3-06cb-5907-86c4-24f4829087fd', 'ea4dbf7e-fb0e-5d8e-bb84-14f211484a9b', 'data-and-spreadsheets', 'البيانات وجداول البيانات', 'Data and Spreadsheets', '## ما الذي يمكنه المساعدة فيه؟

- **كتابة الصيغ (Formulas):** صف المطلوب بالكلمات، واطلب الصيغة وشرحها، مع تحديد برنامجك (Excel أو Google Sheets) وأسماء الأعمدة.
- **تنظيف البيانات (Data Cleaning):** توحيد التواريخ، إزالة التكرار، تقسيم الأعمدة، توحيد كتابة الأسماء.
- **فهم البيانات:** اقتراح تحليلات أو رسوم مناسبة، وشرح النتائج بلغة بسيطة.

## قاعدة ذهبية: جرّب على عينة

أي صيغة أو كود يقدمه النموذج **اختبره على عينة صغيرة معروف ناتجها** قبل تطبيقه على كل البيانات. قد تكون الصيغة صحيحة شكلاً وخاطئة منطقاً.

## الأرقام تحتاج حذراً

النماذج قد تخطئ في الحساب المباشر. للحسابات المهمة، اجعل النموذج يكتب **صيغة أو كوداً** وتنفذه أنت أو الأداة، بدل أن يحسب بنفسه.

## الخصوصية

لا ترفع بيانات عملاء أو موظفين أو بيانات مالية حساسة إلى أداة غير معتمدة. طبّق **تقليل البيانات (Data Minimization)**: احذف الأعمدة غير اللازمة، واستبدل المعرّفات الحقيقية برموز.', 9, 3) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '3ab956d3-06cb-5907-86c4-24f4829087fd';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('3ab956d3-06cb-5907-86c4-24f4829087fd' AS UUID), id FROM glossary_terms WHERE term_en = 'Data Cleaning';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('3ab956d3-06cb-5907-86c4-24f4829087fd' AS UUID), id FROM glossary_terms WHERE term_en = 'Formula';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('3ab956d3-06cb-5907-86c4-24f4829087fd' AS UUID), id FROM glossary_terms WHERE term_en = 'Data Minimization';
INSERT INTO quizzes (id, lesson_id) VALUES ('f8cb4642-d37c-56f2-a575-8392f61d54e5', '3ab956d3-06cb-5907-86c4-24f4829087fd') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('16bf14dc-2297-5404-8bd4-335ff582be66', 'f8cb4642-d37c-56f2-a575-8392f61d54e5', 1, 'ماذا تفعل قبل تطبيق صيغة اقترحها النموذج على كل بياناتك؟', 'الاختبار على عينة يكشف الأخطاء المنطقية مبكراً.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '16bf14dc-2297-5404-8bd4-335ff582be66';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d99e2858-c8ed-5d02-aa1d-9895417b2320', '16bf14dc-2297-5404-8bd4-335ff582be66', 1, 'تطبقها فوراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f4442beb-b1b7-5843-bb7c-a46f6bd8a91d', '16bf14dc-2297-5404-8bd4-335ff582be66', 2, 'تطلب منه تأكيد صحتها فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('06176839-bbf5-5706-a2fb-2f970e833885', '16bf14dc-2297-5404-8bd4-335ff582be66', 3, 'تجربها على عينة صغيرة معروف ناتجها', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('72d9ed16-aa34-55fa-8007-0b5f9a3409fc', '16bf14dc-2297-5404-8bd4-335ff582be66', 4, 'تحذف البيانات الأصلية', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('4c55baeb-f919-54dd-aa20-741097dd4589', 'f8cb4642-d37c-56f2-a575-8392f61d54e5', 2, 'ما الأسلوب الأنسب للحسابات المهمة؟', 'التنفيذ الحسابي الفعلي أوثق من الحساب النصي.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '4c55baeb-f919-54dd-aa20-741097dd4589';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('eca46268-1c52-5984-a40c-569bb25a364d', '4c55baeb-f919-54dd-aa20-741097dd4589', 1, 'أن يحسب النموذج بذاكرته', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f2331f54-3b8f-5d4f-893d-c2770b56fd64', '4c55baeb-f919-54dd-aa20-741097dd4589', 2, 'أن يكتب صيغة أو كوداً تنفذه أداة حسابية', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('83b8d4ce-58af-5dc5-b675-eae21eb7f54f', '4c55baeb-f919-54dd-aa20-741097dd4589', 3, 'تقدير الناتج بالنظر', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('8470c78e-4d29-5d2c-b544-aaaf4d7f460b', '4c55baeb-f919-54dd-aa20-741097dd4589', 4, 'تجاهل الدقة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('c849b437-4f94-5fea-b670-4f9b16a6c84f', 'f8cb4642-d37c-56f2-a575-8392f61d54e5', 3, 'أي ممارسة تحمي الخصوصية عند تحليل بيانات الموظفين؟', 'تقليل البيانات وإخفاء الهوية يحدّان من المخاطر.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'c849b437-4f94-5fea-b670-4f9b16a6c84f';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('dedeca13-18fe-5e39-b176-5fc29a750c09', 'c849b437-4f94-5fea-b670-4f9b16a6c84f', 1, 'رفع الملف كاملاً دون تعديل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3191c17e-a332-52c0-ab69-9e50fa0a1aa5', 'c849b437-4f94-5fea-b670-4f9b16a6c84f', 2, 'مشاركة الملف مع أكثر من أداة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('eb33e808-460d-5cf4-b090-75463d50f4f3', 'c849b437-4f94-5fea-b670-4f9b16a6c84f', 3, 'كتابة أسماء الموظفين في الأمر', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e1fa1299-3f2f-5988-9363-147a1b76e520', 'c849b437-4f94-5fea-b670-4f9b16a6c84f', 4, 'حذف الأعمدة غير اللازمة واستبدال المعرّفات بالرموز قبل الرفع', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('34d6783f-30ae-5536-9842-3f6855e7fe8c', 'ea4dbf7e-fb0e-5d8e-bb84-14f211484a9b', 'learning-with-ai', 'التعلم بمساعدة الذكاء الاصطناعي', 'Learning with AI', '## مدرّس خصوصي متاح دائماً… بشروط

يمكن للذكاء الاصطناعي أن يشرح المفهوم بأكثر من طريقة ويصحح فهمك ويولّد أسئلة. لكن التعلم الحقيقي يحدث حين **تفكر أنت**.

## طرق فعالة

- **اطلب الشرح بمستواك:** "اشرح الانحدار الخطي لطالب ثانوي، ثم لمهندس."
- **الاسترجاع النشط (Active Recall):** "اسألني خمسة أسئلة عن الدرس ولا تعطني الإجابات قبل أن أجيب."
- **تقنية فاينمان (Feynman Technique):** اشرح الفكرة بكلماتك، واطلب من النموذج أن يكشف ثغرات شرحك.
- **أمثلة وتمارين:** اطلب تمارين متدرجة الصعوبة.
- **خطة دراسة:** حدّد وقتك وهدفك واطلب جدولاً.

## احذر

- **لا تسلّم التفكير بالكامل:** إذا كان النموذج يحل الواجب بدلاً منك فلن تتعلم.
- تحقق من المعلومات المهمة، خاصة في الرياضيات والعلوم، لأن الشرح الواثق قد يكون خاطئاً.
- اجمع مصادر موثوقة كالكتب والدورات ولا تكتفِ بمحادثة واحدة.', 8, 4) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '34d6783f-30ae-5536-9842-3f6855e7fe8c';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('34d6783f-30ae-5536-9842-3f6855e7fe8c' AS UUID), id FROM glossary_terms WHERE term_en = 'Active Recall';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('34d6783f-30ae-5536-9842-3f6855e7fe8c' AS UUID), id FROM glossary_terms WHERE term_en = 'Feynman Technique';
INSERT INTO quizzes (id, lesson_id) VALUES ('223a67ef-1f01-5008-9be6-a9b057fde98b', '34d6783f-30ae-5536-9842-3f6855e7fe8c') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('6a045519-4a50-5ae4-80dc-4c3f0f5fac09', '223a67ef-1f01-5008-9be6-a9b057fde98b', 1, 'ما الاسترجاع النشط (Active Recall)؟', 'محاولة الاسترجاع تقوّي الذاكرة أكثر من القراءة السلبية.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '6a045519-4a50-5ae4-80dc-4c3f0f5fac09';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('46b302ba-96b8-59b1-a670-ec5b902d0391', '6a045519-4a50-5ae4-80dc-4c3f0f5fac09', 1, 'إعادة قراءة الملخص مراراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('650abcec-6a18-5a25-b75d-d19f24ac049c', '6a045519-4a50-5ae4-80dc-4c3f0f5fac09', 2, 'أن تحاول تذكر الإجابة بنفسك من خلال أسئلة قبل رؤية الحل', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('826a5df5-936f-5f45-97c8-78e0a81c20a1', '6a045519-4a50-5ae4-80dc-4c3f0f5fac09', 3, 'نسخ الإجابات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('60f3bd24-8f43-5d16-87ce-8b709a923cbd', '6a045519-4a50-5ae4-80dc-4c3f0f5fac09', 4, 'الاستماع لشرح طويل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('0d29ab0e-37cb-5e18-bcf2-b267b11380b3', '223a67ef-1f01-5008-9be6-a9b057fde98b', 2, 'ما أفضل استخدام للنموذج أثناء حل واجب؟', 'الاستفادة تكون حين تبذل جهد التفكير وتستخدم النموذج للتوجيه.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '0d29ab0e-37cb-5e18-bcf2-b267b11380b3';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('da9db4d7-486c-576c-ba3b-7d7dd34ee56e', '0d29ab0e-37cb-5e18-bcf2-b267b11380b3', 1, 'أن يحل الواجب كاملاً لتنسخه', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2f797fc4-e838-5187-9795-50c532809e71', '0d29ab0e-37cb-5e18-bcf2-b267b11380b3', 2, 'أن يكتب لك الإجابة النهائية فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('829a007e-c687-58b4-845e-28b41224e25a', '0d29ab0e-37cb-5e18-bcf2-b267b11380b3', 3, 'ألا تستخدمه إطلاقاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4756b547-0398-5a36-a23c-c9c39683a58d', '0d29ab0e-37cb-5e18-bcf2-b267b11380b3', 4, 'أن يعطيك تلميحات ويصحح محاولتك ويشرح أخطاءك', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('ff756804-7642-5d44-9992-480b1c19d9db', '223a67ef-1f01-5008-9be6-a9b057fde98b', 3, 'لماذا نتحقق مما يشرحه النموذج؟', 'التحقق من مصادر موثوقة جزء من التعلم الجيد.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'ff756804-7642-5d44-9992-480b1c19d9db';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('decdbd0c-edca-52fd-aace-0236bf4b313d', 'ff756804-7642-5d44-9992-480b1c19d9db', 1, 'لأنه يرفض الشرح الصحيح', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2a88bf6a-31ad-52fb-aa65-7706fd55ee87', 'ff756804-7642-5d44-9992-480b1c19d9db', 2, 'لأن الشرح بالعربية غير ممكن', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('19d4c11f-57ff-5727-8681-79b03fe69267', 'ff756804-7642-5d44-9992-480b1c19d9db', 3, 'لأنه لا يعرف التعليم', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('16dafe58-4d08-5d0d-8fbd-261a1e26fd92', 'ff756804-7642-5d44-9992-480b1c19d9db', 4, 'لأنه قد يخطئ بثقة، خاصة في التفاصيل العلمية والرياضية', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;

-- ---------- دورة: ml-fundamentals ----------
INSERT INTO courses (id, slug, title_ar, title_en, description_ar, description_en, level, category, position) VALUES ('00d97659-ad4a-52b9-883e-3bb68be7b843', 'ml-fundamentals', 'أساسيات تعلم الآلة', 'Machine Learning Fundamentals', 'افهم كيف تتعلم الآلة من البيانات: أنواع التعلم، والتدريب والتعميم، ومقاييس التقييم، والشبكات العصبية، وجودة البيانات.', 'Understand how machines learn from data: learning types, generalization, metrics, neural networks and data quality.', 'intermediate', 'machine-learning', 4) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, description_ar = EXCLUDED.description_ar, description_en = EXCLUDED.description_en, level = EXCLUDED.level, category = EXCLUDED.category, position = EXCLUDED.position, updated_at = now();
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('1bc17886-bf59-57e3-8f21-9edde2957233', '00d97659-ad4a-52b9-883e-3bb68be7b843', 'supervised-unsupervised', 'التعلم الخاضع للإشراف وغير الخاضع', 'Supervised and Unsupervised Learning', '## أنواع التعلم الرئيسية

### التعلم الخاضع للإشراف (Supervised Learning)

تعطي النظام أمثلة **مُعنونة (Labeled)**: مدخل مع الإجابة الصحيحة، فيتعلم العلاقة بينهما. وله مهمتان شائعتان:

- **التصنيف (Classification):** التنبؤ بفئة، مثل: رسالة مزعجة أم لا؟
- **الانحدار (Regression):** التنبؤ برقم، مثل: سعر منزل.

### التعلم غير الخاضع للإشراف (Unsupervised Learning)

بيانات **بلا عناوين**، والهدف اكتشاف بنية فيها. من أشهر مهامه **التجميع (Clustering)**: تقسيم العملاء إلى مجموعات متشابهة السلوك.

### التعلم التعزيزي (Reinforcement Learning)

يتعلم **عميل (Agent)** بالتجربة والخطأ داخل بيئة، ويحصل على **مكافآت** على الأفعال الجيدة. من تطبيقاته الألعاب والروبوتات.

## كيف تختار؟

- لديك إجابات معروفة للأمثلة؟ فالتعلم الخاضع للإشراف.
- تريد اكتشاف أنماط في بيانات بلا عناوين؟ تعلم غير خاضع.
- نظام يتخذ قرارات متتالية ويتلقى مكافآت؟ تعلم تعزيزي.', 10, 1) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '1bc17886-bf59-57e3-8f21-9edde2957233';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1bc17886-bf59-57e3-8f21-9edde2957233' AS UUID), id FROM glossary_terms WHERE term_en = 'Supervised Learning';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1bc17886-bf59-57e3-8f21-9edde2957233' AS UUID), id FROM glossary_terms WHERE term_en = 'Unsupervised Learning';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1bc17886-bf59-57e3-8f21-9edde2957233' AS UUID), id FROM glossary_terms WHERE term_en = 'Classification';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1bc17886-bf59-57e3-8f21-9edde2957233' AS UUID), id FROM glossary_terms WHERE term_en = 'Regression';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1bc17886-bf59-57e3-8f21-9edde2957233' AS UUID), id FROM glossary_terms WHERE term_en = 'Clustering';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1bc17886-bf59-57e3-8f21-9edde2957233' AS UUID), id FROM glossary_terms WHERE term_en = 'Reinforcement Learning';
INSERT INTO quizzes (id, lesson_id) VALUES ('62f515f6-076b-5771-a011-db66beb04abc', '1bc17886-bf59-57e3-8f21-9edde2957233') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('3545a25b-4b91-554c-9cd2-0e5062216e92', '62f515f6-076b-5771-a011-db66beb04abc', 1, 'أي مهمة تُعد انحداراً (Regression)؟', 'الانحدار يتنبأ بقيمة رقمية مستمرة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '3545a25b-4b91-554c-9cd2-0e5062216e92';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c33d661a-d3a5-5ffe-88be-58bb66608448', '3545a25b-4b91-554c-9cd2-0e5062216e92', 1, 'تحديد هل الصورة قطة أم كلب', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5b0f8de3-aeb7-5aa9-b91a-b3c6010de5e2', '3545a25b-4b91-554c-9cd2-0e5062216e92', 2, 'تقسيم العملاء إلى مجموعات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5cdcdbcd-82e7-561a-8ee2-c69580eaec41', '3545a25b-4b91-554c-9cd2-0e5062216e92', 3, 'التنبؤ بسعر منزل بناءً على مساحته وموقعه', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6d119a62-1c4a-5fe0-8d6e-3343045f85c5', '3545a25b-4b91-554c-9cd2-0e5062216e92', 4, 'تعلم لعبة عبر المكافآت', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('a1d06375-5f2e-5324-bd59-ef36e0f1d861', '62f515f6-076b-5771-a011-db66beb04abc', 2, 'ما الذي يميز التعلم الخاضع للإشراف؟', 'العناوين (Labels) هي ما يشرف على التعلم.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'a1d06375-5f2e-5324-bd59-ef36e0f1d861';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f9ad9193-38b9-5f80-a740-1c106c735c1d', 'a1d06375-5f2e-5324-bd59-ef36e0f1d861', 1, 'لا يحتاج بيانات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('0489f79c-8634-5cc6-96ad-1d0c9936c5c8', 'a1d06375-5f2e-5324-bd59-ef36e0f1d861', 2, 'تحتوي بياناته على إجابات صحيحة (عناوين) للأمثلة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('15647091-d970-55ed-b84b-b21b182c0154', 'a1d06375-5f2e-5324-bd59-ef36e0f1d861', 3, 'لا توجد فيه نتائج معروفة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b4c5d0a1-a88f-5a71-835d-77574b4ac010', 'a1d06375-5f2e-5324-bd59-ef36e0f1d861', 4, 'يعتمد على المكافآت فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('fc0c8c20-017f-5100-90c8-ca7349c42624', '62f515f6-076b-5771-a011-db66beb04abc', 3, 'تريد تقسيم عملاء متجرك إلى مجموعات متشابهة دون عناوين مسبقة. أي نهج مناسب؟', 'التجميع يكتشف المجموعات من البيانات نفسها.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'fc0c8c20-017f-5100-90c8-ca7349c42624';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b4784971-ec7b-5718-b7e9-00409ae4a0da', 'fc0c8c20-017f-5100-90c8-ca7349c42624', 1, 'تجميع (Clustering) كتعلم غير خاضع', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('18171bd9-974d-58fe-829b-ab2d7cb24c82', 'fc0c8c20-017f-5100-90c8-ca7349c42624', 2, 'تصنيف خاضع للإشراف', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('0b975be7-d97f-5ace-81e5-a62fdee747ae', 'fc0c8c20-017f-5100-90c8-ca7349c42624', 3, 'انحدار', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('fc415c1d-d292-5992-9820-c1f64a4703df', 'fc0c8c20-017f-5100-90c8-ca7349c42624', 4, 'تعلم تعزيزي', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('d1cc0c2a-c090-5a4e-88d6-9915f20a2136', '00d97659-ad4a-52b9-883e-3bb68be7b843', 'training-and-generalization', 'التدريب والتعميم', 'Training and Generalization', '## المكونات

- **الخصائص (Features):** المعطيات التي يدخلها النموذج، مثل مساحة المنزل.
- **العنوان (Label):** ما نريد التنبؤ به، مثل السعر.

## تقسيم البيانات

نقسم البيانات إلى ثلاثة أجزاء غالباً:

1. **مجموعة التدريب (Training Set):** يتعلم منها النموذج.
2. **مجموعة التحقق (Validation Set):** لضبط الإعدادات ومقارنة النماذج.
3. **مجموعة الاختبار (Test Set):** تُحفظ جانباً لتقييم نهائي صادق على بيانات لم يرها.

## الفرط في التخصيص (Overfitting)

يحدث حين **يحفظ** النموذج تفاصيل بيانات التدريب وضجيجها، فيبدو ممتازاً عليها ويضعف على بيانات جديدة. ونقيضه **قصور التخصيص (Underfitting)**: نموذج بسيط لا يلتقط النمط أصلاً.

**علامة الفرط في التخصيص:** أداء عالٍ على التدريب وأداء أضعف بوضوح على التحقق أو الاختبار.

## تسرب البيانات (Data Leakage)

أن تتسرب معلومات من الاختبار أو من المستقبل إلى التدريب، فتبدو النتائج رائعة بشكل مضلل. مثال: استخدام عمود يُحسب بعد وقوع الحدث الذي تتنبأ به. تجنبه بفصل البيانات مبكراً ومراجعة كل خاصية.', 11, 2) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'd1cc0c2a-c090-5a4e-88d6-9915f20a2136';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('d1cc0c2a-c090-5a4e-88d6-9915f20a2136' AS UUID), id FROM glossary_terms WHERE term_en = 'Feature';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('d1cc0c2a-c090-5a4e-88d6-9915f20a2136' AS UUID), id FROM glossary_terms WHERE term_en = 'Label';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('d1cc0c2a-c090-5a4e-88d6-9915f20a2136' AS UUID), id FROM glossary_terms WHERE term_en = 'Training Set';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('d1cc0c2a-c090-5a4e-88d6-9915f20a2136' AS UUID), id FROM glossary_terms WHERE term_en = 'Test Set';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('d1cc0c2a-c090-5a4e-88d6-9915f20a2136' AS UUID), id FROM glossary_terms WHERE term_en = 'Overfitting';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('d1cc0c2a-c090-5a4e-88d6-9915f20a2136' AS UUID), id FROM glossary_terms WHERE term_en = 'Data Leakage';
INSERT INTO quizzes (id, lesson_id) VALUES ('d95b70a4-017e-5c40-8df0-83abfccab53d', 'd1cc0c2a-c090-5a4e-88d6-9915f20a2136') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('23b88a01-2b95-5df9-91a3-3d22b7cbf4ea', 'd95b70a4-017e-5c40-8df0-83abfccab53d', 1, 'ما علامة الفرط في التخصيص (Overfitting)؟', 'النموذج حفظ التدريب ولم يعمّم.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '23b88a01-2b95-5df9-91a3-3d22b7cbf4ea';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4803f2ac-e8b5-5f0f-b86c-97446755f611', '23b88a01-2b95-5df9-91a3-3d22b7cbf4ea', 1, 'أداء ضعيف على التدريب والاختبار معاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('433d98c9-bacb-5f35-8a20-ed06369878f1', '23b88a01-2b95-5df9-91a3-3d22b7cbf4ea', 2, 'أداء متطابق تماماً دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('fdee410f-93c4-5dce-b732-502992c08224', '23b88a01-2b95-5df9-91a3-3d22b7cbf4ea', 3, 'أداء ممتاز على التدريب وأضعف بوضوح على بيانات جديدة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4da281ee-721f-5a1a-b3e5-87e48862f0d9', '23b88a01-2b95-5df9-91a3-3d22b7cbf4ea', 4, 'عدم وجود أخطاء إطلاقاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('18c3eb0d-f9a2-5a2f-8615-ffa3d9b30c0c', 'd95b70a4-017e-5c40-8df0-83abfccab53d', 2, 'لماذا نحتفظ بمجموعة اختبار (Test Set) منفصلة؟', 'الاختبار الصادق يتطلب بيانات لم تُستخدم في الضبط.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '18c3eb0d-f9a2-5a2f-8615-ffa3d9b30c0c';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('0d3f4156-cc54-5f76-9d5e-ce6a74e0f15e', '18c3eb0d-f9a2-5a2f-8615-ffa3d9b30c0c', 1, 'لتقييم النموذج النهائي على بيانات لم يرها أثناء التطوير', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f95cccce-cb4c-59a5-9d68-5587adb6057e', '18c3eb0d-f9a2-5a2f-8615-ffa3d9b30c0c', 2, 'لتكبير حجم التدريب', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('8329a031-f9ef-5f04-bc7b-a20629fc78a4', '18c3eb0d-f9a2-5a2f-8615-ffa3d9b30c0c', 3, 'لتسريع التدريب', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('25527b6d-feca-53ec-a266-bc6421dec356', '18c3eb0d-f9a2-5a2f-8615-ffa3d9b30c0c', 4, 'لحذف الأخطاء من البيانات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('f47f1d4f-9737-53ee-8864-b454bc3917a6', 'd95b70a4-017e-5c40-8df0-83abfccab53d', 3, 'أي مما يلي مثال على تسرب البيانات (Data Leakage)؟', 'الخاصية تكشف الجواب نفسه أو معلومة من المستقبل.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'f47f1d4f-9737-53ee-8864-b454bc3917a6';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('95cc49e6-d183-5fad-ac7f-5e9a916b0876', 'f47f1d4f-9737-53ee-8864-b454bc3917a6', 1, 'استخدام مساحة المنزل للتنبؤ بسعره', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5df7ddbb-7c94-521e-923f-53cca035fca9', 'f47f1d4f-9737-53ee-8864-b454bc3917a6', 2, 'تقسيم البيانات إلى ثلاث مجموعات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4b8836de-4e2e-538e-bf72-8849b0fd46bf', 'f47f1d4f-9737-53ee-8864-b454bc3917a6', 3, 'استخدام عمود "تم إلغاء الاشتراك" للتنبؤ بمن سيلغي الاشتراك', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a675bac6-a5bc-5024-b1ff-3c529c9778ae', 'f47f1d4f-9737-53ee-8864-b454bc3917a6', 4, 'تنظيف القيم المفقودة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('69570099-4740-5add-85d0-afd390a3a424', '00d97659-ad4a-52b9-883e-3bb68be7b843', 'evaluation-metrics', 'مقاييس تقييم النماذج', 'Model Evaluation Metrics', '## الدقة وحدها قد تخدعك

**الدقة (Accuracy)** نسبة التنبؤات الصحيحة من الكل. لكنها مضللة مع **البيانات غير المتوازنة**: إن كانت 1% فقط من العمليات احتيالية، فنظام يقول دائماً "ليست احتيالاً" يحقق دقة 99% وهو عديم الفائدة.

## مصفوفة الالتباس (Confusion Matrix)

جدول يوضح أربع حالات في التصنيف الثنائي:

- **TP (إيجابي صحيح):** قلنا إيجابي وهو كذلك.
- **FP (إيجابي كاذب):** قلنا إيجابي وهو سلبي.
- **FN (سلبي كاذب):** قلنا سلبي وهو إيجابي.
- **TN (سلبي صحيح):** قلنا سلبي وهو كذلك.

## المقاييس المشتقة

- **الدقة الموجبة (Precision) = TP ÷ (TP + FP):** من بين ما قلنا عنه إيجابياً، كم كان صحيحاً؟
- **الاستدعاء (Recall) = TP ÷ (TP + FN):** من بين الإيجابيات الحقيقية، كم اكتشفنا؟
- **F1 Score:** المتوسط التوافقي بين Precision وRecall.

## أيهما تفضّل؟

يعتمد على كلفة الخطأ. في فحص مرض خطير نريد **Recall عالياً** كي لا نفوّت حالة. وفي فلتر يحذف رسائل مهمة قد نريد **Precision عالياً** كي لا نحذف رسالة سليمة.', 11, 3) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '69570099-4740-5add-85d0-afd390a3a424';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('69570099-4740-5add-85d0-afd390a3a424' AS UUID), id FROM glossary_terms WHERE term_en = 'Accuracy';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('69570099-4740-5add-85d0-afd390a3a424' AS UUID), id FROM glossary_terms WHERE term_en = 'Precision';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('69570099-4740-5add-85d0-afd390a3a424' AS UUID), id FROM glossary_terms WHERE term_en = 'Recall';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('69570099-4740-5add-85d0-afd390a3a424' AS UUID), id FROM glossary_terms WHERE term_en = 'F1 Score';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('69570099-4740-5add-85d0-afd390a3a424' AS UUID), id FROM glossary_terms WHERE term_en = 'Confusion Matrix';
INSERT INTO quizzes (id, lesson_id) VALUES ('032173c9-50c0-5be6-b9be-1e53ab8daf72', '69570099-4740-5add-85d0-afd390a3a424') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('b74b05f6-7155-50c1-a126-72cb5d864379', '032173c9-50c0-5be6-b9be-1e53ab8daf72', 1, 'لماذا قد تكون الدقة (Accuracy) مضللة؟', 'مع الفئات غير المتوازنة تخفي الدقة ضعف اكتشاف الفئة المهمة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'b74b05f6-7155-50c1-a126-72cb5d864379';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4697adb3-b547-5f53-ba8c-20ae6c3ac39e', 'b74b05f6-7155-50c1-a126-72cb5d864379', 1, 'لأنها دائماً منخفضة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ad0874ce-4130-5ce0-8165-532ad5718b42', 'b74b05f6-7155-50c1-a126-72cb5d864379', 2, 'لأن نموذجاً يتجاهل الفئة النادرة قد يحقق دقة عالية دون فائدة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('aa5c3c6f-de9d-5ffa-a61e-38c6dd498598', 'b74b05f6-7155-50c1-a126-72cb5d864379', 3, 'لأنها لا تُحسب إلا للصور', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('640be24a-e4d3-5cbb-bfee-ebaf829780b3', 'b74b05f6-7155-50c1-a126-72cb5d864379', 4, 'لأنها تعتمد على اللغة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('f2177ae7-f24a-5f9e-a8be-92d5294d3597', '032173c9-50c0-5be6-b9be-1e53ab8daf72', 2, 'ما الاستدعاء (Recall)؟', 'Recall = TP ÷ (TP + FN).') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'f2177ae7-f24a-5f9e-a8be-92d5294d3597';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('eb3515b8-0c7b-5681-9c72-587809010de4', 'f2177ae7-f24a-5f9e-a8be-92d5294d3597', 1, 'نسبة الإجابات الصحيحة من كل البيانات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('bd10ea38-c162-56df-83dc-338b6e117caf', 'f2177ae7-f24a-5f9e-a8be-92d5294d3597', 2, 'سرعة النموذج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('48764d03-72fe-5f27-b035-e26a41ceebb0', 'f2177ae7-f24a-5f9e-a8be-92d5294d3597', 3, 'عدد المعاملات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('41e62ae1-9ebf-5324-bbbb-37d95f8edecb', 'f2177ae7-f24a-5f9e-a8be-92d5294d3597', 4, 'نسبة الحالات الإيجابية الحقيقية التي اكتشفها النموذج', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('5f321e34-574f-5083-a2b8-40b135838473', '032173c9-50c0-5be6-b9be-1e53ab8daf72', 3, 'في فحص طبي لمرض خطير، أي مقياس نركز عليه أكثر عادة؟', 'تفويت حالة حقيقية (FN) مكلف جداً هنا، مع ضرورة موازنة الإنذارات الكاذبة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '5f321e34-574f-5083-a2b8-40b135838473';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f6b54afb-782d-5eec-9a5c-22157d6e4523', '5f321e34-574f-5083-a2b8-40b135838473', 1, 'عدد الصفوف في الجدول', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1cb3bd6e-7336-548a-bfef-3dd98bca5144', '5f321e34-574f-5083-a2b8-40b135838473', 2, 'حجم الملف', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2cdc08ac-8ab7-50d7-9deb-873cac6af590', '5f321e34-574f-5083-a2b8-40b135838473', 3, 'سرعة الواجهة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('102c258d-fb4c-5460-b426-f79cea2576dd', '5f321e34-574f-5083-a2b8-40b135838473', 4, 'الاستدعاء (Recall) كي لا نفوّت المصابين', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('36f4eca5-7df6-54f7-96f0-fa8d5e03b152', '00d97659-ad4a-52b9-883e-3bb68be7b843', 'neural-networks-basics', 'أساسيات الشبكات العصبية', 'Neural Networks Basics', '## البنية

**الشبكة العصبية (Neural Network)** مكونة من طبقات من **العقد (Neurons)**. كل عقدة تستقبل أرقاماً وتضربها في **أوزان (Weights)** وتجمعها ثم تمررها عبر **دالة تنشيط (Activation Function)** ترسل الناتج للطبقة التالية. الطبقات الكثيرة هي ما يجعل الشبكة "عميقة".

## كيف تتعلم؟

1. تمرر مثالاً عبر الشبكة فتنتج **تنبؤاً**.
2. تقيس الخطأ بـ**دالة الخسارة (Loss Function)**.
3. تحسب كيف يؤثر كل وزن في الخطأ بواسطة **الانتشار العكسي (Backpropagation)**.
4. تعدّل الأوزان قليلاً في الاتجاه الذي يقلل الخسارة بطريقة **النزول التدريجي (Gradient Descent)**.
5. تكرر ملايين المرات على بيانات كثيرة.

## متى يستحق التعلم العميق؟

يبرع مع البيانات المعقدة كالصور والنصوص والصوت، لكنه عادةً يحتاج **بيانات كثيرة** و**قوة حوسبة** وجهداً أكبر في الضبط. للبيانات الجدولية الصغيرة قد تكون النماذج الأبسط أفضل وأسهل تفسيراً.

## ملاحظة

الشبكات العصبية مستوحاة فكرياً من الدماغ، لكنها نماذج رياضية مبسطة جداً، ولا تعمل كالدماغ البيولوجي.', 11, 4) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '36f4eca5-7df6-54f7-96f0-fa8d5e03b152';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('36f4eca5-7df6-54f7-96f0-fa8d5e03b152' AS UUID), id FROM glossary_terms WHERE term_en = 'Neural Network';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('36f4eca5-7df6-54f7-96f0-fa8d5e03b152' AS UUID), id FROM glossary_terms WHERE term_en = 'Weight';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('36f4eca5-7df6-54f7-96f0-fa8d5e03b152' AS UUID), id FROM glossary_terms WHERE term_en = 'Loss Function';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('36f4eca5-7df6-54f7-96f0-fa8d5e03b152' AS UUID), id FROM glossary_terms WHERE term_en = 'Gradient Descent';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('36f4eca5-7df6-54f7-96f0-fa8d5e03b152' AS UUID), id FROM glossary_terms WHERE term_en = 'Backpropagation';
INSERT INTO quizzes (id, lesson_id) VALUES ('52855c92-a0ae-5ab7-abff-6d79d16e96bb', '36f4eca5-7df6-54f7-96f0-fa8d5e03b152') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('cefa98c6-df06-554a-8640-c3455a10ff48', '52855c92-a0ae-5ab7-abff-6d79d16e96bb', 1, 'ما وظيفة دالة الخسارة (Loss Function)؟', 'تقليل الخسارة هو هدف عملية التدريب.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'cefa98c6-df06-554a-8640-c3455a10ff48';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('8b1d07e4-cafc-5c9c-8891-0d9972839ae4', 'cefa98c6-df06-554a-8640-c3455a10ff48', 1, 'قياس مقدار خطأ النموذج ليُعدَّل في ضوئه', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f7a0fd6b-992e-5ab7-810a-8f005b9cbe74', 'cefa98c6-df06-554a-8640-c3455a10ff48', 2, 'تسريع الاتصال بالإنترنت', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2808fcd6-8714-502d-8466-b4712db131c0', 'cefa98c6-df06-554a-8640-c3455a10ff48', 3, 'تخزين البيانات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('429676e8-8de8-5ccb-ad45-f4f697fb131f', 'cefa98c6-df06-554a-8640-c3455a10ff48', 4, 'ترجمة المدخلات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('c3dd9950-1e6c-5b47-92c7-2be327efa03d', '52855c92-a0ae-5ab7-abff-6d79d16e96bb', 2, 'ما الذي يُعدَّل أثناء تدريب الشبكة العصبية؟', 'التدريب ضبط تدريجي للأوزان لتقليل الخطأ.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'c3dd9950-1e6c-5b47-92c7-2be327efa03d';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b18d809a-8504-5359-aad5-9fbee248c051', 'c3dd9950-1e6c-5b47-92c7-2be327efa03d', 1, 'لغة البرمجة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ee8b94b9-94ee-5478-b652-3fe2c59b737c', 'c3dd9950-1e6c-5b47-92c7-2be327efa03d', 2, 'الأوزان (Weights)', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ad21decb-0ba9-5281-80ea-39c47ba5c9e3', 'c3dd9950-1e6c-5b47-92c7-2be327efa03d', 3, 'عدد المستخدمين', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('75005f37-a914-5d9c-b54a-0414f1249364', 'c3dd9950-1e6c-5b47-92c7-2be327efa03d', 4, 'حجم الشاشة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('d8913a10-65ce-5614-b4fc-0c94b4337062', '52855c92-a0ae-5ab7-abff-6d79d16e96bb', 3, 'أي بيانات يتفوق فيها التعلم العميق عادةً؟', 'التعلم العميق يستفيد من حجم البيانات وتعقيدها.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'd8913a10-65ce-5614-b4fc-0c94b4337062';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3887d8d9-13d7-503e-be90-5acc64bfd48a', 'd8913a10-65ce-5614-b4fc-0c94b4337062', 1, 'جدول صغير من عشرين صفاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('828064d5-69bb-5d7a-a373-9b1331a4d394', 'd8913a10-65ce-5614-b4fc-0c94b4337062', 2, 'قائمة أسماء قصيرة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('df8ad545-8082-5587-9791-5bab99e231d2', 'd8913a10-65ce-5614-b4fc-0c94b4337062', 3, 'صور ونصوص وصوت بكميات كبيرة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4e82134d-4e8e-5561-b9e6-2a3839c3d30b', 'd8913a10-65ce-5614-b4fc-0c94b4337062', 4, 'ملف إعدادات صغير', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('e729b419-9e46-5ccd-b773-48e5aa28672f', '00d97659-ad4a-52b9-883e-3bb68be7b843', 'data-quality', 'جودة البيانات', 'Data Quality', '## قاعدة قديمة وصحيحة

"مدخلات سيئة تعطي مخرجات سيئة" (Garbage In, Garbage Out). جودة النموذج تتبع جودة البيانات التي دُرِّب عليها.

## مشاكل شائعة

- **قيم مفقودة (Missing Values):** تُعالج بحذفها أو تعويضها بحذر.
- **تكرارات (Duplicates):** تضخم الوزن الفعلي لبعض الأمثلة وقد تسرّب بيانات بين التدريب والاختبار.
- **قيم شاذة (Outliers):** قد تكون أخطاء إدخال أو حالات حقيقية نادرة؛ افحص قبل الحذف.
- **عناوين خاطئة (Label Noise):** أخطاء في التصنيف اليدوي تضعف التعلم.
- **تحيز العينة (Sampling Bias):** إن لم تمثّل البيانات الواقع، تعمّم النتائج بشكل خاطئ. مثال: تدريب نظام تعرف على الوجوه على فئات محدودة فيضعف على غيرها.

## ممارسات جيدة

1. افهم مصدر البيانات وكيف جُمعت.
2. افحص التوزيعات والفئات النادرة.
3. نظّف بشكل **موثق وقابل للتكرار** (تنظيف البيانات – Data Cleaning).
4. قيّم الأداء على فئات فرعية، لا على المتوسط العام فقط.
5. راجع الجوانب القانونية والأخلاقية لجمع البيانات.', 9, 5) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'e729b419-9e46-5ccd-b773-48e5aa28672f';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('e729b419-9e46-5ccd-b773-48e5aa28672f' AS UUID), id FROM glossary_terms WHERE term_en = 'Data Cleaning';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('e729b419-9e46-5ccd-b773-48e5aa28672f' AS UUID), id FROM glossary_terms WHERE term_en = 'Bias';
INSERT INTO quizzes (id, lesson_id) VALUES ('05049b6f-2a17-5ec5-b167-5a4c2ff2452e', 'e729b419-9e46-5ccd-b773-48e5aa28672f') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('05014b0e-d5c4-5ab9-b136-2946f800b1af', '05049b6f-2a17-5ec5-b167-5a4c2ff2452e', 1, 'ماذا تعني عبارة Garbage In, Garbage Out؟', 'لا يعوض أي نموذج عن بيانات رديئة أو غير ممثِّلة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '05014b0e-d5c4-5ab9-b136-2946f800b1af';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('69258b95-27b0-53d5-9f20-99c35ac429a5', '05014b0e-d5c4-5ab9-b136-2946f800b1af', 1, 'أن النماذج تحذف البيانات السيئة تلقائياً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('276a8c5a-a1e3-5ec1-9e29-a04870fc06e5', '05014b0e-d5c4-5ab9-b136-2946f800b1af', 2, 'أن البيانات لا تؤثر في النموذج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1be19a7f-f309-548a-ac86-df50895828d9', '05014b0e-d5c4-5ab9-b136-2946f800b1af', 3, 'أن الأخطاء تختفي بزيادة التدريب', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('77ac9b3b-2096-54fb-a098-70cd77baa9f4', '05014b0e-d5c4-5ab9-b136-2946f800b1af', 4, 'أن جودة المخرجات تتبع جودة المدخلات', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('34cb0ba5-ee13-5660-a7ed-c8fd2c072cb6', '05049b6f-2a17-5ec5-b167-5a4c2ff2452e', 2, 'ما مشكلة وجود تكرارات (Duplicates) بين التدريب والاختبار؟', 'يرى النموذج في الاختبار أمثلة شبيهة بما حفظه.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '34cb0ba5-ee13-5660-a7ed-c8fd2c072cb6';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f6b62766-1972-5cda-9d77-b1599513e967', '34cb0ba5-ee13-5660-a7ed-c8fd2c072cb6', 1, 'لا مشكلة إطلاقاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('cff1dec0-be5a-52ec-9f1a-915dbc497610', '34cb0ba5-ee13-5660-a7ed-c8fd2c072cb6', 2, 'تسرّع التدريب دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c47af015-e8df-5064-9bd7-0ee93a929a5d', '34cb0ba5-ee13-5660-a7ed-c8fd2c072cb6', 3, 'قد تجعل نتائج الاختبار متفائلة بشكل مضلل', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('aec30e65-9c13-52bf-9b47-f781729c8311', '34cb0ba5-ee13-5660-a7ed-c8fd2c072cb6', 4, 'تقلل حجم الملف', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('3473db7b-b970-5938-8d97-eebb4d0c50f6', '05049b6f-2a17-5ec5-b167-5a4c2ff2452e', 3, 'لماذا نقيّم الأداء على فئات فرعية وليس المتوسط العام فقط؟', 'الأداء قد يختلف كثيراً بين الفئات رغم متوسط جيد.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '3473db7b-b970-5938-8d97-eebb4d0c50f6';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('66bad534-7c30-5b66-9cf6-a0b49e2cd8b9', '3473db7b-b970-5938-8d97-eebb4d0c50f6', 1, 'لأن المتوسط غير موجود', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3594d07e-e903-5900-8abc-67151a265139', '3473db7b-b970-5938-8d97-eebb4d0c50f6', 2, 'لتصغير النموذج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('24f611bb-a679-57a9-821f-cea2bedd0dca', '3473db7b-b970-5938-8d97-eebb4d0c50f6', 3, 'لأن المتوسط قد يخفي ضعفاً شديداً مع مجموعة معينة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d7f57e0d-2cf8-5046-9cae-7c5783762406', '3473db7b-b970-5938-8d97-eebb4d0c50f6', 4, 'لتغيير لغة البيانات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;

-- ---------- دورة: building-with-llms ----------
INSERT INTO courses (id, slug, title_ar, title_en, description_ar, description_en, level, category, position) VALUES ('7da1b379-20c7-5293-857c-83470e68e3a5', 'building-with-llms', 'البناء باستخدام النماذج اللغوية', 'Building with LLMs', 'للمطورين: واجهات النماذج البرمجية (APIs)، والتضمينات و RAG، واستخدام الأدوات، والوكلاء (Agents)، والتقييم والأمان.', 'For developers: LLM APIs, embeddings and RAG, tool use, agents, evaluation and security.', 'advanced', 'engineering', 5) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, description_ar = EXCLUDED.description_ar, description_en = EXCLUDED.description_en, level = EXCLUDED.level, category = EXCLUDED.category, position = EXCLUDED.position, updated_at = now();
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('6c1ab577-c541-5e27-9870-50a6a856f500', '7da1b379-20c7-5293-857c-83470e68e3a5', 'llm-api-basics', 'أساسيات واجهات النماذج البرمجية', 'LLM API Basics', '## كيف يعمل الطلب؟

تتعامل التطبيقات مع النموذج عبر **واجهة برمجية (API)**. يتضمن الطلب عادةً:

- **النموذج (Model)** المطلوب استخدامه.
- **الرسائل (Messages)** بأدوار مثل: النظام (System) والمستخدم (User) والمساعد (Assistant).
- **معاملات (Parameters)** مثل الحد الأقصى للرموز المولّدة ودرجة الحرارة.

وتتفاوت أسماء الحقول وتفاصيلها بين المزودين، فارجع دائماً إلى وثائق المزوّد الذي تستخدمه.

## الواجهة عديمة الحالة (Stateless)

النموذج لا يتذكر الطلبات السابقة من تلقاء نفسه. لإجراء محادثة، **ترسل السجل ذي الصلة** مع كل طلب. وهذا يعني أن طول السجل يزيد التكلفة ويستهلك نافذة السياق، فاختصره أو لخّصه عند الحاجة.

## البث (Streaming)

بدل انتظار الإجابة كاملة، تستقبلها قطعاً أثناء توليدها، فتبدو الواجهة أسرع للمستخدم.

## الأمان والاعتمادية

- **مفتاح الواجهة (API Key)** سر. لا تضعه أبداً في تطبيق جوال أو كود متصفح؛ ضعه على خادمك فقط، ودع التطبيق يتصل بخادمك.
- ضع **حدوداً للاستخدام** لكل مستخدم لمنع إساءة الاستخدام وتضخم الفاتورة.
- تعامل مع **حدود المعدل (Rate Limits)** والأخطاء المؤقتة بإعادة المحاولة المتدرجة.
- سجّل الأخطاء دون تسجيل بيانات حساسة.', 12, 1) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '6c1ab577-c541-5e27-9870-50a6a856f500';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6c1ab577-c541-5e27-9870-50a6a856f500' AS UUID), id FROM glossary_terms WHERE term_en = 'API';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6c1ab577-c541-5e27-9870-50a6a856f500' AS UUID), id FROM glossary_terms WHERE term_en = 'API Key';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6c1ab577-c541-5e27-9870-50a6a856f500' AS UUID), id FROM glossary_terms WHERE term_en = 'Stateless';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6c1ab577-c541-5e27-9870-50a6a856f500' AS UUID), id FROM glossary_terms WHERE term_en = 'Streaming';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6c1ab577-c541-5e27-9870-50a6a856f500' AS UUID), id FROM glossary_terms WHERE term_en = 'Rate Limit';
INSERT INTO quizzes (id, lesson_id) VALUES ('cef97189-db89-59ba-a6d3-5e1527e806c6', '6c1ab577-c541-5e27-9870-50a6a856f500') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('bf6fb21e-c38d-55ab-baef-afd193847966', 'cef97189-db89-59ba-a6d3-5e1527e806c6', 1, 'لماذا نقول إن واجهات النماذج عديمة الحالة (Stateless)؟', 'حفظ سياق المحادثة مسؤولية تطبيقك.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'bf6fb21e-c38d-55ab-baef-afd193847966';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d91c3296-25a2-5287-abd4-4142453f64c5', 'bf6fb21e-c38d-55ab-baef-afd193847966', 1, 'لأنها لا تعمل بدون إنترنت', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('34e44b5e-facd-599a-8b02-85e288bfb976', 'bf6fb21e-c38d-55ab-baef-afd193847966', 2, 'لأنها لا تقبل الرسائل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('9559438f-8840-5fd0-bf25-e03f3b3cc770', 'bf6fb21e-c38d-55ab-baef-afd193847966', 3, 'لأن النموذج لا يتذكر الطلبات السابقة، ونرسل السجل المطلوب مع كل طلب', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('dbedf536-52a3-5001-bf9e-adc7c98b0e7a', 'bf6fb21e-c38d-55ab-baef-afd193847966', 4, 'لأنها لا تحتاج مفتاحاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('b263b86d-9302-5f28-b0fa-01d4af558377', 'cef97189-db89-59ba-a6d3-5e1527e806c6', 2, 'أين يجب أن يُحفظ مفتاح الواجهة (API Key)؟', 'المفاتيح داخل التطبيقات يمكن استخراجها وإساءة استخدامها.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'b263b86d-9302-5f28-b0fa-01d4af558377';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b0ff2740-e092-5a1d-8ecd-34c6ab936acd', 'b263b86d-9302-5f28-b0fa-01d4af558377', 1, 'داخل كود تطبيق الجوال', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f1fd6a48-4ba5-51da-831b-340bef8c6cd0', 'b263b86d-9302-5f28-b0fa-01d4af558377', 2, 'في صفحة الويب العامة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5285d666-ee80-5c59-8840-e1fcd5650af7', 'b263b86d-9302-5f28-b0fa-01d4af558377', 3, 'في مستودع GitHub عام', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e3faedda-197e-5f90-8a04-70ca0e8d883b', 'b263b86d-9302-5f28-b0fa-01d4af558377', 4, 'على خادمك الخلفي كسر، مع اتصال التطبيق بالخادم', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('8ad0e99a-1932-54e3-b023-2aa30eabd1bf', 'cef97189-db89-59ba-a6d3-5e1527e806c6', 3, 'ما فائدة البث (Streaming)؟', 'يخفض زمن الانتظار الظاهري للمستخدم.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '8ad0e99a-1932-54e3-b023-2aa30eabd1bf';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b7a869f8-c81f-5f6a-a934-4ec903818723', '8ad0e99a-1932-54e3-b023-2aa30eabd1bf', 1, 'زيادة دقة النموذج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e40990a0-15b6-53fe-8bab-baae75c00fee', '8ad0e99a-1932-54e3-b023-2aa30eabd1bf', 2, 'تقليل عدد الرموز دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2bbe08f9-d6e4-5c8f-b44b-d39882fc9be9', '8ad0e99a-1932-54e3-b023-2aa30eabd1bf', 3, 'إلغاء الحاجة إلى المفتاح', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f5c60e5c-ea27-5f57-8879-075709628dc7', '8ad0e99a-1932-54e3-b023-2aa30eabd1bf', 4, 'عرض الإجابة تدريجياً أثناء توليدها مما يحسّن تجربة المستخدم', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('ce5d1eb7-4674-566d-8730-270f4b5d33be', '7da1b379-20c7-5293-857c-83470e68e3a5', 'embeddings-and-rag', 'التضمينات والتوليد المعزز بالاسترجاع', 'Embeddings and RAG', '## التضمينات (Embeddings)

**التضمين (Embedding)** تحويل نص إلى **متجه (Vector)** من الأرقام يمثل معناه، بحيث تكون النصوص المتقاربة في المعنى متقاربة في الفضاء الرياضي. هذا يسمح بالبحث بالمعنى لا بمطابقة الكلمات فقط.

## قاعدة المتجهات (Vector Database)

تخزن المتجهات وتجيب بسرعة عن سؤال: ما أقرب المقاطع لهذا السؤال؟

## التوليد المعزز بالاسترجاع (RAG)

**Retrieval-Augmented Generation** يعطي النموذج معلومات من مصادرك قبل أن يجيب، فيجيب بناءً عليها:

1. **التقطيع (Chunking):** تقسيم المستندات إلى مقاطع مناسبة.
2. **التضمين:** حساب متجه لكل مقطع وتخزينه.
3. **الاسترجاع:** تضمين سؤال المستخدم وجلب أقرب المقاطع.
4. **التعزيز:** إضافة المقاطع إلى الأمر مع تعليمات بالاعتماد عليها.
5. **التوليد:** يجيب النموذج، ويُفضّل أن يذكر المصدر.

## الفوائد والحدود

- يجعل الإجابات أحدث وأقرب لبياناتك، ويقلل الهلوسة، **لكنه لا يلغيها**.
- جودة الاسترجاع حاسمة: إن جُلبت مقاطع غير ذات صلة ضعفت الإجابة.
- اضبط حجم المقاطع، وجرّب، وقِس الجودة.
- احترم صلاحيات الوصول: لا تسمح للمستخدم باسترجاع مستندات لا يحق له رؤيتها.', 13, 2) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'ce5d1eb7-4674-566d-8730-270f4b5d33be';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('ce5d1eb7-4674-566d-8730-270f4b5d33be' AS UUID), id FROM glossary_terms WHERE term_en = 'Embedding';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('ce5d1eb7-4674-566d-8730-270f4b5d33be' AS UUID), id FROM glossary_terms WHERE term_en = 'Vector Database';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('ce5d1eb7-4674-566d-8730-270f4b5d33be' AS UUID), id FROM glossary_terms WHERE term_en = 'Retrieval-Augmented Generation';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('ce5d1eb7-4674-566d-8730-270f4b5d33be' AS UUID), id FROM glossary_terms WHERE term_en = 'Chunking';
INSERT INTO quizzes (id, lesson_id) VALUES ('3a22995b-8070-5150-ac03-ba728d5e09b6', 'ce5d1eb7-4674-566d-8730-270f4b5d33be') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('1894b9c3-6ce8-560d-8143-c4ade28be0d2', '3a22995b-8070-5150-ac03-ba728d5e09b6', 1, 'ما التضمين (Embedding)؟', 'المتجهات المتقاربة تدل غالباً على معانٍ متقاربة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '1894b9c3-6ce8-560d-8143-c4ade28be0d2';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3a654e0c-76af-584c-8212-13e65e687e38', '1894b9c3-6ce8-560d-8143-c4ade28be0d2', 1, 'ضغط الملفات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a2694f78-7115-5c71-a5bf-7835312c8d57', '1894b9c3-6ce8-560d-8143-c4ade28be0d2', 2, 'ترجمة النص', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e6e50c00-fe7b-5eef-9ac8-bb238f56b98c', '1894b9c3-6ce8-560d-8143-c4ade28be0d2', 3, 'تمثيل رقمي (متجه) لمعنى النص يسمح بالبحث بالتشابه', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('23b3171e-b1c3-5959-a76c-ca62b1aea3f2', '1894b9c3-6ce8-560d-8143-c4ade28be0d2', 4, 'تشفير كلمة المرور', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('bad535f7-e53c-5250-a3e5-cd0380723350', '3a22995b-8070-5150-ac03-ba728d5e09b6', 2, 'ما الخطوة الأولى في عملية RAG بعد تجهيز المستندات؟', 'يُضمَّن السؤال وتُجلب أقرب المقاطع ثم تُضاف إلى الأمر.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'bad535f7-e53c-5250-a3e5-cd0380723350';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('260634f1-9805-57fa-8a25-0f31204e2b98', 'bad535f7-e53c-5250-a3e5-cd0380723350', 1, 'استرجاع المقاطع الأقرب لسؤال المستخدم', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('b7dae3db-3241-58e1-8192-9f3e6d7c3130', 'bad535f7-e53c-5250-a3e5-cd0380723350', 2, 'طلب إجابة من النموذج دون سياق', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ba274088-45c0-59ce-8b46-0a8ca106833f', 'bad535f7-e53c-5250-a3e5-cd0380723350', 3, 'حذف قاعدة المتجهات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a280d335-74f0-5a0c-bad6-bb1a69687b42', 'bad535f7-e53c-5250-a3e5-cd0380723350', 4, 'إعادة تدريب النموذج بالكامل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('f3786f7f-03aa-5c7a-bffd-6bedf7b21ef9', '3a22995b-8070-5150-ac03-ba728d5e09b6', 3, 'أي عبارة عن RAG صحيحة؟', 'نجاحه مرهون بجودة الاسترجاع وبصياغة الأمر.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'f3786f7f-03aa-5c7a-bffd-6bedf7b21ef9';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c71db4a5-4d85-54d4-809b-6c86e56145f9', 'f3786f7f-03aa-5c7a-bffd-6bedf7b21ef9', 1, 'يلغي الهلوسة نهائياً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d46bcb19-3d3c-52c6-8a5c-30df16f2cfa7', 'f3786f7f-03aa-5c7a-bffd-6bedf7b21ef9', 2, 'يقلل الهلوسة غالباً لكنه لا يضمن إلغاءها', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4a3ec96c-3cb3-541f-8664-de5385b293b4', 'f3786f7f-03aa-5c7a-bffd-6bedf7b21ef9', 3, 'لا يحتاج استرجاعاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('79f0420f-c22d-5343-89a0-0258cc830e09', 'f3786f7f-03aa-5c7a-bffd-6bedf7b21ef9', 4, 'يعمل بدون مستندات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('4179d32e-92a7-5f42-8635-e7faf939a30b', '7da1b379-20c7-5293-857c-83470e68e3a5', 'tool-use', 'استخدام الأدوات واستدعاء الدوال', 'Tool Use and Function Calling', '## الفكرة

النموذج وحده يولّد نصاً. **استخدام الأدوات (Tool Use)** أو **استدعاء الدوال (Function Calling)** يتيح له أن **يطلب** تنفيذ دالة في تطبيقك، مثل البحث في قاعدة بيانات أو إرسال بريد أو حجز موعد.

## الدورة

1. تصف لتطبيقك الأدوات المتاحة: الاسم والوصف والمعاملات.
2. يقرر النموذج أن أداة مناسبة، ويعيد **طلب استدعاء** بمعاملات مقترحة.
3. **كودك أنت** هو الذي ينفذ الدالة فعلياً.
4. تعيد النتيجة إلى النموذج ليكمل الإجابة.

النموذج لا ينفذ شيئاً بنفسه؛ هو يقترح، وتطبيقك ينفذ.

## قواعد أمان أساسية

- **تحقق من المعاملات (Validate):** عاملها كمدخلات غير موثوقة.
- **أقل صلاحية ممكنة (Least Privilege):** أعطِ الأداة أضيق وصول يلزمها؛ قراءة فقط إن كفى.
- **موافقة بشرية** للإجراءات الحساسة أو التي لا رجعة فيها: حذف، دفع، إرسال خارجي.
- **سجّل** الاستدعاءات للمراجعة.
- اكتب **أوصافاً دقيقة** للأدوات؛ فالنموذج يختار بناءً عليها.', 12, 3) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '4179d32e-92a7-5f42-8635-e7faf939a30b';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('4179d32e-92a7-5f42-8635-e7faf939a30b' AS UUID), id FROM glossary_terms WHERE term_en = 'Tool Use';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('4179d32e-92a7-5f42-8635-e7faf939a30b' AS UUID), id FROM glossary_terms WHERE term_en = 'Function Calling';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('4179d32e-92a7-5f42-8635-e7faf939a30b' AS UUID), id FROM glossary_terms WHERE term_en = 'Least Privilege';
INSERT INTO quizzes (id, lesson_id) VALUES ('eb891f8c-a688-5c3b-b519-d6140de00ad3', '4179d32e-92a7-5f42-8635-e7faf939a30b') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('17837687-ee70-55d1-a1f9-86e55a6f532b', 'eb891f8c-a688-5c3b-b519-d6140de00ad3', 1, 'من ينفذ الدالة فعلياً في استدعاء الدوال (Function Calling)؟', 'النموذج يولّد طلب الاستدعاء فقط، والتنفيذ مسؤولية التطبيق.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '17837687-ee70-55d1-a1f9-86e55a6f532b';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('aaf61711-ec9a-59ee-b980-e79be1f67add', '17837687-ee70-55d1-a1f9-86e55a6f532b', 1, 'النموذج بنفسه', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7e7182fd-d55e-5218-b0bd-84b4e523c366', '17837687-ee70-55d1-a1f9-86e55a6f532b', 2, 'المستخدم يدوياً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('88a5bd65-b805-501b-9b7a-acd649923083', '17837687-ee70-55d1-a1f9-86e55a6f532b', 3, 'قاعدة المتجهات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('bf156ee1-9934-51b9-af10-7ef9e8604bb4', '17837687-ee70-55d1-a1f9-86e55a6f532b', 4, 'كود تطبيقك، بعد أن يقترح النموذج الاستدعاء', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('cb8eac2e-e2af-5b29-bda5-174e3c6fe615', 'eb891f8c-a688-5c3b-b519-d6140de00ad3', 2, 'ما مبدأ أقل صلاحية (Least Privilege)؟', 'تقليل الصلاحيات يقلل الضرر عند حدوث خطأ أو هجوم.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'cb8eac2e-e2af-5b29-bda5-174e3c6fe615';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('21e572fc-d493-5186-844c-b192bd193d0c', 'cb8eac2e-e2af-5b29-bda5-174e3c6fe615', 1, 'إعطاء النموذج وصولاً كاملاً لتسهيل العمل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2fc877fa-b228-50b2-8d73-75add662c4b6', 'cb8eac2e-e2af-5b29-bda5-174e3c6fe615', 2, 'منح الأداة أضيق صلاحيات تحتاجها فقط', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('77da8f81-31e8-52f1-8418-6849affe1b8e', 'cb8eac2e-e2af-5b29-bda5-174e3c6fe615', 3, 'منع استخدام الأدوات نهائياً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('55a7a2f2-46f2-5084-b394-726264655cb0', 'cb8eac2e-e2af-5b29-bda5-174e3c6fe615', 4, 'استخدام أداة واحدة دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('f67cc448-83df-5773-a7ff-c409d240af92', 'eb891f8c-a688-5c3b-b519-d6140de00ad3', 3, 'ماذا نفعل قبل تنفيذ إجراء لا رجعة فيه مثل حذف بيانات؟', 'الإجراءات الحساسة تحتاج إنساناً في الحلقة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'f67cc448-83df-5773-a7ff-c409d240af92';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f77ab180-1a03-5144-8fb8-91ee47ca8272', 'f67cc448-83df-5773-a7ff-c409d240af92', 1, 'ننفذه تلقائياً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5dabfcbd-6891-5ce6-9e88-b72151850b91', 'f67cc448-83df-5773-a7ff-c409d240af92', 2, 'نكرر الاستدعاء', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('67b2eab6-b32f-55f4-a71d-0450900e3b4f', 'f67cc448-83df-5773-a7ff-c409d240af92', 3, 'نطلب موافقة بشرية صريحة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4c3dcbae-5261-54eb-affb-c37dc2be466d', 'f67cc448-83df-5773-a7ff-c409d240af92', 4, 'نرفع درجة الحرارة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('50b161ea-eedf-50c9-b25d-27088dbc10a1', '7da1b379-20c7-5293-857c-83470e68e3a5', 'agents', 'الوكلاء الذكيون', 'AI Agents', '## ما الوكيل (Agent)؟

**الوكيل الذكي (AI Agent)** نظام يستخدم نموذجاً لغوياً لتحقيق هدف عبر **دورة متكررة**: يخطط، يستخدم أدوات، يلاحظ النتائج، ثم يقرر الخطوة التالية حتى ينتهي أو يتوقف.

## الدورة (Agentic Loop)

1. **الهدف:** يحدده المستخدم.
2. **التفكير/التخطيط:** يقرر ما يفعله الآن.
3. **الفعل:** يستدعي أداة.
4. **الملاحظة:** يقرأ النتيجة.
5. يكرر حتى يتحقق الهدف أو يصل إلى حد أقصى.

## متى لا تحتاج وكيلاً؟

كلما كان المسار معروفاً، فسلسلة ثابتة من الخطوات (Workflow) أبسط وأرخص وأقل عرضة للخطأ. الوكلاء تناسب المهام المفتوحة التي لا يمكن تحديد خطواتها مسبقاً.

## تحديات

- **الأخطاء تتراكم** عبر الخطوات الطويلة.
- **التكلفة والزمن** تزداد بعدد الدورات.
- **صعوبة التنبؤ بالسلوك** والاختبار.
- **المخاطر الأمنية** حين يملك الوكيل أدوات قوية.

## ضوابط عملية (Guardrails)

حد أقصى للدورات والتكلفة، وصلاحيات ضيقة، وموافقة بشرية للإجراءات الحساسة (Human in the Loop)، وتسجيل كامل للخطوات، وبيئات تجريبية قبل الإنتاج.', 12, 4) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '50b161ea-eedf-50c9-b25d-27088dbc10a1';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('50b161ea-eedf-50c9-b25d-27088dbc10a1' AS UUID), id FROM glossary_terms WHERE term_en = 'AI Agent';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('50b161ea-eedf-50c9-b25d-27088dbc10a1' AS UUID), id FROM glossary_terms WHERE term_en = 'Agentic Loop';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('50b161ea-eedf-50c9-b25d-27088dbc10a1' AS UUID), id FROM glossary_terms WHERE term_en = 'Guardrails';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('50b161ea-eedf-50c9-b25d-27088dbc10a1' AS UUID), id FROM glossary_terms WHERE term_en = 'Human in the Loop';
INSERT INTO quizzes (id, lesson_id) VALUES ('4907137f-7459-5a27-b5c0-c1de81a41966', '50b161ea-eedf-50c9-b25d-27088dbc10a1') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('818a0d15-6b21-52bf-90f1-8092c6e3b95f', '4907137f-7459-5a27-b5c0-c1de81a41966', 1, 'ما الذي يميز الوكيل (Agent) عن طلب واحد إلى النموذج؟', 'الوكيل يتخذ خطوات متتالية ويتكيف مع نتائجها.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '818a0d15-6b21-52bf-90f1-8092c6e3b95f';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6fbd2b0b-e17f-5987-a967-6d686487b42c', '818a0d15-6b21-52bf-90f1-8092c6e3b95f', 1, 'أنه لا يستخدم نموذجاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('fff58337-b02a-5ec6-b238-4460723851d5', '818a0d15-6b21-52bf-90f1-8092c6e3b95f', 2, 'أنه أرخص دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3cc68493-cff7-5f24-a162-3aec9c983bf5', '818a0d15-6b21-52bf-90f1-8092c6e3b95f', 3, 'أنه لا يخطئ', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1127831b-4548-5ad0-aa89-d20c1b456509', '818a0d15-6b21-52bf-90f1-8092c6e3b95f', 4, 'دورة متكررة من التخطيط والفعل والملاحظة نحو هدف', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('772c9de6-7e70-5c04-97e7-8e6d9c4d1391', '4907137f-7459-5a27-b5c0-c1de81a41966', 2, 'متى يكون Workflow ثابت أفضل من وكيل؟', 'البساطة أكثر اعتمادية وأقل تكلفة حين يكون المسار واضحاً.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '772c9de6-7e70-5c04-97e7-8e6d9c4d1391';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e938d9aa-a08c-52b5-8f93-cd361053d424', '772c9de6-7e70-5c04-97e7-8e6d9c4d1391', 1, 'عندما لا نعرف ما نريد', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('25a12f06-b2ac-5389-b283-4d07a7f2cea6', '772c9de6-7e70-5c04-97e7-8e6d9c4d1391', 2, 'عندما تكون خطوات المهمة معروفة ومحددة مسبقاً', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f02dad59-3bc5-52a4-a705-578db37a6650', '772c9de6-7e70-5c04-97e7-8e6d9c4d1391', 3, 'عندما نريد أعلى تكلفة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6a20ae59-cf27-5743-9312-d6a7d834bc82', '772c9de6-7e70-5c04-97e7-8e6d9c4d1391', 4, 'لا يكون أفضل أبداً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('d6498af6-2842-511e-8686-655c75c4dd1d', '4907137f-7459-5a27-b5c0-c1de81a41966', 3, 'أي ضابط يحدّ من مخاطر الوكلاء؟', 'الضوابط تحصر الضرر وتتيح المراجعة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'd6498af6-2842-511e-8686-655c75c4dd1d';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('16d37605-5d45-5af5-bf60-d329ad228961', 'd6498af6-2842-511e-8686-655c75c4dd1d', 1, 'إعطاؤه كل الصلاحيات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('34d00586-1d08-5228-b8f9-3debc2dcb5b8', 'd6498af6-2842-511e-8686-655c75c4dd1d', 2, 'حد أقصى للدورات وصلاحيات ضيقة وموافقة بشرية للإجراءات الحساسة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('93e2af0c-93ec-5ea8-8c69-01559e987a0e', 'd6498af6-2842-511e-8686-655c75c4dd1d', 3, 'إزالة السجلات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1c48c760-0a2d-585e-9ab0-ea0f2afe2139', 'd6498af6-2842-511e-8686-655c75c4dd1d', 4, 'رفع درجة الحرارة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('6d2c0b98-4b7b-5b6f-a69c-18d4b4e7bbb4', '7da1b379-20c7-5293-857c-83470e68e3a5', 'evaluation-and-security', 'التقييم والتكلفة والأمان', 'Evaluation, Cost and Security', '## التقييم (Evaluation)

لا تحكم على تطبيقك بتجربة أو اثنتين. ابنِ **مجموعة تقييم (Eval Set)**: عشرات إلى مئات الأمثلة الممثلة لحالات الاستخدام، مع مخرجات متوقعة أو **معايير تصحيح (Rubrics)**. شغّلها عند كل تعديل في الأمر أو النموذج لاكتشاف التراجع (Regressions). ويمكن استخدام نموذج آخر كمقيّم، لكن راجع عينة منه بشرياً.

## التكلفة والزمن

تحسب التكلفة غالباً بعدد **الرموز (Tokens)** المدخلة والمولّدة. لخفضها: اختصر السياق، وخزّن النتائج المتكررة، واختر النموذج الأصغر حيث يكفي، وحدّد الحد الأقصى للمخرجات.

## حقن الأوامر (Prompt Injection)

- **المباشر:** المستخدم نفسه يحاول تجاوز تعليماتك.
- **غير المباشر:** نص خبيث داخل صفحة أو مستند أو بريد يقرؤه تطبيقك، فيحاول توجيه النموذج.

لا يوجد حل واحد يضمن الحماية. اتبع **دفاعاً متعدد الطبقات**:

1. عامل أي نص خارجي كبيانات غير موثوقة، وافصله بوضوح عن تعليماتك.
2. طبّق **أقل صلاحية (Least Privilege)** على الأدوات.
3. تحقق من المخرجات ومعاملات الأدوات برمجياً.
4. اطلب موافقة بشرية للإجراءات الحساسة.
5. لا تضع أسراراً داخل الأمر.
6. اختبر تطبيقك بهجمات تجريبية. ويمكنك الاطلاع على قائمة OWASP لمخاطر تطبيقات النماذج اللغوية كمرجع.', 13, 5) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '6d2c0b98-4b7b-5b6f-a69c-18d4b4e7bbb4';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6d2c0b98-4b7b-5b6f-a69c-18d4b4e7bbb4' AS UUID), id FROM glossary_terms WHERE term_en = 'Evaluation';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6d2c0b98-4b7b-5b6f-a69c-18d4b4e7bbb4' AS UUID), id FROM glossary_terms WHERE term_en = 'Prompt Injection';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6d2c0b98-4b7b-5b6f-a69c-18d4b4e7bbb4' AS UUID), id FROM glossary_terms WHERE term_en = 'Least Privilege';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6d2c0b98-4b7b-5b6f-a69c-18d4b4e7bbb4' AS UUID), id FROM glossary_terms WHERE term_en = 'Token';
INSERT INTO quizzes (id, lesson_id) VALUES ('80f5b9bb-7617-5162-ac71-a19e09fce9aa', '6d2c0b98-4b7b-5b6f-a69c-18d4b4e7bbb4') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('67142946-011f-5fc3-a920-9e8d895699b6', '80f5b9bb-7617-5162-ac71-a19e09fce9aa', 1, 'لماذا نبني مجموعة تقييم (Eval Set)؟', 'التقييم المنتظم يمنع الاعتماد على انطباعات من تجارب قليلة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '67142946-011f-5fc3-a920-9e8d895699b6';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c8c28665-bd91-560f-a5de-b473a7102d9b', '67142946-011f-5fc3-a920-9e8d895699b6', 1, 'لتزيين التوثيق', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ebc204c8-1f19-5af3-887a-4deb1fce96dd', '67142946-011f-5fc3-a920-9e8d895699b6', 2, 'لتقليل عدد المستخدمين', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a893bf3a-1e1f-592e-a763-4158283be665', '67142946-011f-5fc3-a920-9e8d895699b6', 3, 'لقياس الجودة بشكل منهجي واكتشاف التراجع بعد كل تعديل', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('aefd2e06-dcc6-508b-a7c6-8f82d9a81648', '67142946-011f-5fc3-a920-9e8d895699b6', 4, 'لإلغاء الحاجة للاختبار البشري', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('d64ac715-43c0-52f2-b268-729bb203a4ea', '80f5b9bb-7617-5162-ac71-a19e09fce9aa', 2, 'ما حقن الأوامر غير المباشر؟', 'النموذج قد يعامل محتوى خارجياً كأنه تعليمات.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'd64ac715-43c0-52f2-b268-729bb203a4ea';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3c5f195d-75b2-58b3-b3b4-ef13cbcf516d', 'd64ac715-43c0-52f2-b268-729bb203a4ea', 1, 'أن يكتب المستخدم تعليمات في المحادثة فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6a656ef0-beb9-5e1f-bab1-e4426c4efb94', 'd64ac715-43c0-52f2-b268-729bb203a4ea', 2, 'تعطل الخادم', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('9defe237-e23e-5e7b-ab68-b02a23221df3', 'd64ac715-43c0-52f2-b268-729bb203a4ea', 3, 'أن يكون النص الخبيث داخل محتوى خارجي يقرؤه التطبيق، كصفحة ويب أو بريد', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2777913d-a16b-5831-afc3-b55b8ca2e2c9', 'd64ac715-43c0-52f2-b268-729bb203a4ea', 4, 'نسيان المفتاح', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('fbce6f09-2b0a-5512-8583-b5743b844858', '80f5b9bb-7617-5162-ac71-a19e09fce9aa', 3, 'أي إجراء أنسب لخفض تكلفة تطبيقك؟', 'التكلفة تتبع عدد الرموز وحجم النموذج.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'fbce6f09-2b0a-5512-8583-b5743b844858';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('362f3823-e18d-5f4b-956c-61299e2c3d87', 'fbce6f09-2b0a-5512-8583-b5743b844858', 1, 'اختصار السياق واختيار النموذج الأصغر الكافي وتحديد حد للمخرجات', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f88fbcc1-913e-5735-ad9a-4b486ca55511', 'fbce6f09-2b0a-5512-8583-b5743b844858', 2, 'إرسال كل سجل المحادثة دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('adf5cb16-cd3b-5239-b592-172a755085ae', 'fbce6f09-2b0a-5512-8583-b5743b844858', 3, 'إلغاء التسجيل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f8daa1d8-617c-5e3b-9940-fb0a7f567d5d', 'fbce6f09-2b0a-5512-8583-b5743b844858', 4, 'رفع درجة الحرارة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;

-- ---------- دورة: ai-ethics-safety ----------
INSERT INTO courses (id, slug, title_ar, title_en, description_ar, description_en, level, category, position) VALUES ('93d85a68-792d-529c-8437-997991a23172', 'ai-ethics-safety', 'أخلاقيات وسلامة الذكاء الاصطناعي', 'AI Ethics and Safety', 'افهم التحيز والإنصاف، وحماية البيانات الشخصية، وحقوق المؤلف والشفافية، والتضليل والتزييف العميق، لتستخدم الذكاء الاصطناعي بمسؤولية.', 'Understand bias and fairness, data protection, copyright and transparency, misinformation and deepfakes.', 'intermediate', 'ethics', 6) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, description_ar = EXCLUDED.description_ar, description_en = EXCLUDED.description_en, level = EXCLUDED.level, category = EXCLUDED.category, position = EXCLUDED.position, updated_at = now();
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('801c59e5-05e1-516b-aa04-5b6cd6e0b7dc', '93d85a68-792d-529c-8437-997991a23172', 'bias-and-fairness', 'التحيز والإنصاف', 'Bias and Fairness', '## من أين يأتي التحيز (Bias)؟

النماذج تتعلم من بيانات أنتجها البشر، فقد تتعلم معها أنماطاً غير عادلة:

- **بيانات غير ممثِّلة (Sampling Bias):** فئات قليلة التمثيل فيضعف الأداء معها.
- **تحيز تاريخي:** بيانات تعكس تمييزاً سابقاً، كقرارات توظيف قديمة منحازة.
- **تحيز التسمية:** عناوين وضعها بشر بأحكام مسبقة.
- **تحيز التصميم:** اختيارات المطور في تعريف الهدف أو المقاييس.

## الإنصاف (Fairness)

لا يوجد تعريف رياضي واحد للإنصاف يناسب كل الحالات، وبعض التعريفات تتعارض. لذلك يجب تحديد **من قد يتأثر** و**ما معنى العدل في هذا السياق** بالتشاور مع المعنيين.

## ممارسات عملية

1. افحص تمثيل الفئات في البيانات.
2. قيّم الأداء **لكل مجموعة** على حدة.
3. لا تستخدم النموذج وحده في قرارات تمس حياة الناس كالتوظيف والإقراض والقبول دون إشراف بشري وآلية اعتراض.
4. وثّق حدود النموذج وحالات الاستخدام غير المناسبة.
5. راقب الأداء بعد النشر؛ فالتحيز قد يظهر لاحقاً.', 10, 1) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '801c59e5-05e1-516b-aa04-5b6cd6e0b7dc';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('801c59e5-05e1-516b-aa04-5b6cd6e0b7dc' AS UUID), id FROM glossary_terms WHERE term_en = 'Bias';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('801c59e5-05e1-516b-aa04-5b6cd6e0b7dc' AS UUID), id FROM glossary_terms WHERE term_en = 'Fairness';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('801c59e5-05e1-516b-aa04-5b6cd6e0b7dc' AS UUID), id FROM glossary_terms WHERE term_en = 'Sampling Bias';
INSERT INTO quizzes (id, lesson_id) VALUES ('7d174a0a-48a5-543b-9f95-9630807a966c', '801c59e5-05e1-516b-aa04-5b6cd6e0b7dc') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('ecbe00f9-a423-5d98-9dba-4e656206a52b', '7d174a0a-48a5-543b-9f95-9630807a966c', 1, 'أي مصدر هو مثال على تحيز العينة (Sampling Bias)؟', 'عدم تمثيل البيانات للواقع ينتج أداءً متفاوتاً بين الفئات.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'ecbe00f9-a423-5d98-9dba-4e656206a52b';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c7e9ec58-dc2d-5230-aa68-8659e758a821', 'ecbe00f9-a423-5d98-9dba-4e656206a52b', 1, 'اختيار لون الواجهة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2a497022-6563-53b7-88e4-11a0c019a5d8', 'ecbe00f9-a423-5d98-9dba-4e656206a52b', 2, 'زيادة سرعة الخادم', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('0d90f108-b5d8-59eb-b82e-bddf4d8f6e3a', 'ecbe00f9-a423-5d98-9dba-4e656206a52b', 3, 'حذف بيانات مكررة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('09818a81-a603-5982-9a05-61efa9e6c28c', 'ecbe00f9-a423-5d98-9dba-4e656206a52b', 4, 'بيانات تدريب تمثّل فئة محدودة من الناس فيضعف الأداء مع غيرها', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('505a9ad8-f4e3-5ad5-b04d-cc5080ff3f62', '7d174a0a-48a5-543b-9f95-9630807a966c', 2, 'ما أفضل ممارسة عند تقييم نموذج يؤثر في الناس؟', 'المتوسط قد يخفي ضعفاً شديداً مع فئة معينة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '505a9ad8-f4e3-5ad5-b04d-cc5080ff3f62';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('da05b89e-2c38-5925-9813-a7fd418b4c7d', '505a9ad8-f4e3-5ad5-b04d-cc5080ff3f62', 1, 'الاكتفاء بمتوسط الدقة العام', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('083f2cf8-14db-5cf6-96fb-18c1b90f95a6', '505a9ad8-f4e3-5ad5-b04d-cc5080ff3f62', 2, 'إخفاء النتائج', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('55840a4b-9d4c-51ac-b245-7beaec7295b8', '505a9ad8-f4e3-5ad5-b04d-cc5080ff3f62', 3, 'قياس الأداء لكل مجموعة على حدة ومراجعة الفوارق', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('76cb4648-2b0e-55b6-9fd4-029ae50fab83', '505a9ad8-f4e3-5ad5-b04d-cc5080ff3f62', 4, 'تجاهل الشكاوى', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('c3debc00-48c5-5a12-9eab-371d867f7539', '7d174a0a-48a5-543b-9f95-9630807a966c', 3, 'هل يوجد تعريف واحد للإنصاف (Fairness) يناسب جميع الحالات؟', 'اختيار تعريف الإنصاف قرار قيمي وسياقي.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'c3debc00-48c5-5a12-9eab-371d867f7539';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('51e327d2-a55f-5c32-b10e-213eab89c024', 'c3debc00-48c5-5a12-9eab-371d867f7539', 1, 'نعم، تعريف واحد رياضي ثابت', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('6d5cee4d-c6fd-5204-9c21-f76b9193ba0a', 'c3debc00-48c5-5a12-9eab-371d867f7539', 2, 'لا، وقد تتعارض بعض التعريفات فيجب تحديد السياق والمتأثرين', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d43575f0-eeae-5a50-aacf-9a36f08e9743', 'c3debc00-48c5-5a12-9eab-371d867f7539', 3, 'نعم إذا كان النموذج كبيراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('adbf513b-b0e6-5fca-9740-7c3ff6579a50', 'c3debc00-48c5-5a12-9eab-371d867f7539', 4, 'لا يُستخدم هذا المفهوم أصلاً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('edb68c58-6c4c-566e-8e95-eb253a442054', '93d85a68-792d-529c-8437-997991a23172', 'privacy-and-data-protection', 'الخصوصية وحماية البيانات', 'Privacy and Data Protection', '## البيانات الشخصية (Personal Data)

أي معلومة تدل على شخص محدد أو يمكن أن تدل عليه: الاسم، رقم الهوية، الهاتف، البريد، الموقع، الصور، الصوت، السجلات الصحية والمالية، وحتى مجموعة معلومات عادية إذا اجتمعت.

## المبادئ الأساسية

- **الموافقة (Consent) والشفافية:** أخبر الناس بما تجمعه ولماذا وكيف يُستخدم.
- **تقليل البيانات (Data Minimization):** اجمع واحتفظ بما يلزم فقط.
- **تحديد الغرض:** لا تستخدم البيانات في غرض مختلف عما أُخبر به صاحبها.
- **الأمان:** تشفير، وصلاحيات، وتسجيل للوصول.
- **حقوق الأفراد:** كالاطلاع والتصحيح والحذف بحسب القانون المطبق.

## إخفاء الهوية (Anonymization)

إزالة الاسم وحده لا تكفي دائماً؛ فقد يمكن إعادة التعرف على الأشخاص بدمج حقول مثل تاريخ الميلاد والمدينة والمهنة. الإخفاء الحقيقي أصعب مما يبدو.

## القوانين

تختلف من بلد لآخر، ومن أمثلتها **GDPR** في الاتحاد الأوروبي، ونظام حماية البيانات الشخصية في المملكة العربية السعودية. إن كنت تجمع بيانات مستخدمين فراجع القانون المطبق في بلدك وبلدان مستخدميك، واستشر مختصاً قانونياً.', 10, 2) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = 'edb68c58-6c4c-566e-8e95-eb253a442054';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('edb68c58-6c4c-566e-8e95-eb253a442054' AS UUID), id FROM glossary_terms WHERE term_en = 'Personal Data';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('edb68c58-6c4c-566e-8e95-eb253a442054' AS UUID), id FROM glossary_terms WHERE term_en = 'Consent';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('edb68c58-6c4c-566e-8e95-eb253a442054' AS UUID), id FROM glossary_terms WHERE term_en = 'Data Minimization';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('edb68c58-6c4c-566e-8e95-eb253a442054' AS UUID), id FROM glossary_terms WHERE term_en = 'Anonymization';
INSERT INTO quizzes (id, lesson_id) VALUES ('3a4e566f-e6cb-5916-8825-43fea31074ac', 'edb68c58-6c4c-566e-8e95-eb253a442054') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('3dcdd484-1c54-5929-9135-90763ba1d46a', '3a4e566f-e6cb-5916-8825-43fea31074ac', 1, 'أي من التالي يُعد بيانات شخصية (Personal Data)؟', 'أي معلومة تحدد شخصاً أو تدل عليه تُعد بيانات شخصية.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '3dcdd484-1c54-5929-9135-90763ba1d46a';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('8eabf79c-598a-5948-a85a-a2f0591fb9dd', '3dcdd484-1c54-5929-9135-90763ba1d46a', 1, 'معلومة عامة عن حجم الأرض', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e5afb543-6216-53f1-bf3e-0305f12e5a3a', '3dcdd484-1c54-5929-9135-90763ba1d46a', 2, 'اسم برنامج مفتوح المصدر', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5cb6309e-40d3-5639-8127-089645eb0324', '3dcdd484-1c54-5929-9135-90763ba1d46a', 3, 'رقم هوية أو هاتف أو سجل صحي يخص شخصاً', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7d7f50d4-bc24-5042-9936-14aa9bea5745', '3dcdd484-1c54-5929-9135-90763ba1d46a', 4, 'تعريف لمصطلح علمي', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('dfd2808c-4cfb-5e52-8519-24805bd6cf53', '3a4e566f-e6cb-5916-8825-43fea31074ac', 2, 'هل يكفي حذف الاسم لإخفاء الهوية (Anonymization) دائماً؟', 'الإخفاء الفعلي يتطلب مراعاة المعرّفات غير المباشرة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'dfd2808c-4cfb-5e52-8519-24805bd6cf53';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a46fa6f6-9bd9-5006-baba-398ec13000d5', 'dfd2808c-4cfb-5e52-8519-24805bd6cf53', 1, 'نعم دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('50c872cb-5518-565d-bc4d-2c58d48d1814', 'dfd2808c-4cfb-5e52-8519-24805bd6cf53', 2, 'نعم إذا كان الملف صغيراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5abba284-b22a-5f2c-964c-57d95d4d20be', 'dfd2808c-4cfb-5e52-8519-24805bd6cf53', 3, 'لا يُشترط إخفاء الهوية أبداً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5cefe7dd-0716-58c9-8670-2cfe4d977608', 'dfd2808c-4cfb-5e52-8519-24805bd6cf53', 4, 'لا، فدمج حقول أخرى قد يسمح بإعادة التعرف على الشخص', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('a33151ea-e78e-5a7b-b32d-28076ec803f0', '3a4e566f-e6cb-5916-8825-43fea31074ac', 3, 'ما المقصود بتحديد الغرض في حماية البيانات؟', 'تغيير الغرض يتطلب إعلاماً وأحياناً موافقة جديدة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'a33151ea-e78e-5a7b-b32d-28076ec803f0';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('7d5b00bb-823f-5927-9187-f92430560285', 'a33151ea-e78e-5a7b-b32d-28076ec803f0', 1, 'استخدام البيانات للغرض الذي أُعلن لصاحبها فقط', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('11374ec1-44a5-54f3-9b4a-14d667378ac7', 'a33151ea-e78e-5a7b-b32d-28076ec803f0', 2, 'جمع أكبر قدر ممكن من البيانات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a81e27ff-1ff8-5624-adca-2c8494274882', 'a33151ea-e78e-5a7b-b32d-28076ec803f0', 3, 'بيع البيانات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('98de5da5-c466-5988-8930-26a5c164f5bb', 'a33151ea-e78e-5a7b-b32d-28076ec803f0', 4, 'تخزينها بلا نهاية', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('6e4c1a5e-2029-5181-9c07-7416d7dafbc1', '93d85a68-792d-529c-8437-997991a23172', 'copyright-and-transparency', 'حقوق المؤلف والشفافية', 'Copyright and Transparency', '## الوضع القانوني متغير

مسائل **حقوق المؤلف (Copyright)** المتعلقة بالذكاء الاصطناعي ما تزال محل نقاش وقضايا في عدة دول، وتختلف الأحكام من بلد لآخر. لا تفترض أن لك حقوقاً كاملة في كل ما يولده النموذج، ولا أن كل ما ينتجه خالٍ من المخاطر. للمشاريع التجارية استشر مختصاً.

## ممارسات تحمي سمعتك

1. **راجع شروط استخدام الأداة** المتعلقة بملكية المخرجات واستخدامها التجاري.
2. **لا تدّعِ** عملاً ليس لك. تقديم نص مولّد كأنه جهدك في سياق يمنع ذلك قد يُعد **انتحالاً (Plagiarism)**.
3. **لا تدخل أعمالاً محمية** لا تملك حق استخدامها في أدوات خارجية دون إذن.
4. **اذكر المصادر** عند الاستناد إلى أعمال الآخرين.
5. افحص المخرجات للتأكد أنها لا تنسخ نصاً محمياً حرفياً.

## الشفافية (Transparency)

أخبر جمهورك أو جهتك بأن الذكاء الاصطناعي استُخدم حين يكون ذلك مهماً لهم أو مطلوباً. تختلف المتطلبات: بعض المؤتمرات والمجلات والجامعات والمنصات الإعلانية تضع قواعد صريحة. الشفافية تبني الثقة، وتحميك عند ظهور خطأ.', 9, 3) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '6e4c1a5e-2029-5181-9c07-7416d7dafbc1';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6e4c1a5e-2029-5181-9c07-7416d7dafbc1' AS UUID), id FROM glossary_terms WHERE term_en = 'Copyright';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6e4c1a5e-2029-5181-9c07-7416d7dafbc1' AS UUID), id FROM glossary_terms WHERE term_en = 'Transparency';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('6e4c1a5e-2029-5181-9c07-7416d7dafbc1' AS UUID), id FROM glossary_terms WHERE term_en = 'Plagiarism';
INSERT INTO quizzes (id, lesson_id) VALUES ('a829ff52-0a9b-57c3-9cab-1d13f641f04c', '6e4c1a5e-2029-5181-9c07-7416d7dafbc1') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('fbd807ac-89c5-5a3d-89c2-94d9fd8d3e29', 'a829ff52-0a9b-57c3-9cab-1d13f641f04c', 1, 'ما الموقف السليم من ملكية مخرجات الذكاء الاصطناعي؟', 'القوانين والشروط تختلف، والمسألة ما تزال تتطور.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'fbd807ac-89c5-5a3d-89c2-94d9fd8d3e29';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('37eb2af7-75f3-54ff-bf90-00a6ff34fd11', 'fbd807ac-89c5-5a3d-89c2-94d9fd8d3e29', 1, 'أنها دائماً ملك لك دون قيد', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('ef8c40df-6aa4-57b9-b93e-3775b1fc2d41', 'fbd807ac-89c5-5a3d-89c2-94d9fd8d3e29', 2, 'راجع شروط الأداة والقوانين المحلية، لأن الوضع القانوني متغير', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('25849897-069c-5959-8d4c-fb8cba1a110d', 'fbd807ac-89c5-5a3d-89c2-94d9fd8d3e29', 3, 'أنها بلا مالك دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('dc54e889-9f3e-5773-a79a-806dd34874c8', 'fbd807ac-89c5-5a3d-89c2-94d9fd8d3e29', 4, 'أنها محمية في كل دولة بنفس الشكل', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('0ae24f07-0a88-5cf0-b0f7-e6f178e08bb7', 'a829ff52-0a9b-57c3-9cab-1d13f641f04c', 2, 'ما الانتحال (Plagiarism) في سياق الذكاء الاصطناعي؟', 'الاستخدام غير المعلن أو المخالف للقواعد يضر بالمصداقية.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '0ae24f07-0a88-5cf0-b0f7-e6f178e08bb7';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('adad0e9c-c18c-5a1b-898a-a7c6955022d2', '0ae24f07-0a88-5cf0-b0f7-e6f178e08bb7', 1, 'استخدام أداة للتدقيق الإملائي فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('f79fe4f5-df8e-55e4-9bda-e132929b5018', '0ae24f07-0a88-5cf0-b0f7-e6f178e08bb7', 2, 'ذكر المصدر الصحيح', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c378dbb0-e33c-5c5a-b404-e9ee4e32e82a', '0ae24f07-0a88-5cf0-b0f7-e6f178e08bb7', 3, 'الإفصاح عن استخدام الأداة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2630f4ea-8118-5481-8887-d1e184ffa2f9', '0ae24f07-0a88-5cf0-b0f7-e6f178e08bb7', 4, 'تقديم عمل مولّد أو منقول على أنه جهدك حيث يُشترط الأصالة', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('9fa8a0da-05b0-5d35-9348-b83db0a2e2c4', 'a829ff52-0a9b-57c3-9cab-1d13f641f04c', 3, 'متى تفيد الشفافية (Transparency) بخصوص استخدام الذكاء الاصطناعي؟', 'الإفصاح الاستباقي أفضل من اكتشاف الأمر لاحقاً.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '9fa8a0da-05b0-5d35-9348-b83db0a2e2c4';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('aadd1c83-149f-5ccb-94cf-91d1800ca35c', '9fa8a0da-05b0-5d35-9348-b83db0a2e2c4', 1, 'تبني الثقة وتحميك، وقد تكون مطلوبة من الجهة التي تتعامل معها', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('4894eee0-e423-5138-8da0-d757efad2a40', '9fa8a0da-05b0-5d35-9348-b83db0a2e2c4', 2, 'لا فائدة منها', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('68076df2-274a-5e5b-9d7a-c85195c0b1cc', '9fa8a0da-05b0-5d35-9348-b83db0a2e2c4', 3, 'عند حدوث المشكلة فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('a9046696-df22-5bc7-8cdb-d4f960bddff1', '9fa8a0da-05b0-5d35-9348-b83db0a2e2c4', 4, 'عند استخدام لغة أجنبية فقط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO lessons (id, course_id, slug, title_ar, title_en, body_md, duration_min, position) VALUES ('1b8be941-9093-59b1-80e2-20bbcaf793df', '93d85a68-792d-529c-8437-997991a23172', 'misinformation-and-deepfakes', 'التضليل والتزييف العميق', 'Misinformation and Deepfakes', '## المشكلة

أصبح إنتاج نص أو صورة أو صوت أو فيديو يبدو حقيقياً سهلاً وسريعاً. **المعلومات المضللة (Misinformation)** قد تنتشر عن قصد أو بغير قصد، و**التزييف العميق (Deepfake)** محتوى صوتي أو مرئي مصنوع أو معدّل بالذكاء الاصطناعي ليبدو أن شخصاً قال أو فعل شيئاً لم يحدث.

## كيف تحمي نفسك؟

1. **توقف قبل أن تشارك:** المحتوى المثير للغضب أو الخوف يستحق مزيداً من الفحص.
2. **افحص المصدر (Provenance):** من نشره أولاً؟ هل هناك مصدر أصلي موثوق؟
3. **قارن مع وسائل موثوقة متعددة** ومع جهات تدقيق الحقائق.
4. **ابحث عن الصورة عكسياً** لتعرف أصلها وتاريخ ظهورها.
5. لاحظ علامات قد تدل على التزييف: تفاصيل غريبة في اليدين أو الأسنان أو الأضواء، وعدم تطابق الصوت مع حركة الشفاه. لكن غيابها **لا يثبت** أن المحتوى حقيقي، والتقنيات تتحسن.
6. **كن حذراً مع طلبات الأموال** عبر مكالمات أو رسائل صوتية، فقد يُستنسخ صوت قريب منك. اتفق مع أهلك على كلمة سر للتحقق، وأعد الاتصال بالرقم المعروف.

## مسؤوليتك كمنتج للمحتوى

لا تنشئ محتوى يضلل الناس أو ينتحل شخصية أحد أو يسيء إلى سمعته. تأكد من الإذن والسياق، ووضّح حين يكون المحتوى مولّداً.', 9, 4) ON CONFLICT (id) DO UPDATE SET slug = EXCLUDED.slug, title_ar = EXCLUDED.title_ar, title_en = EXCLUDED.title_en, body_md = EXCLUDED.body_md, duration_min = EXCLUDED.duration_min, position = EXCLUDED.position, updated_at = now();
DELETE FROM lesson_terms WHERE lesson_id = '1b8be941-9093-59b1-80e2-20bbcaf793df';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1b8be941-9093-59b1-80e2-20bbcaf793df' AS UUID), id FROM glossary_terms WHERE term_en = 'Misinformation';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1b8be941-9093-59b1-80e2-20bbcaf793df' AS UUID), id FROM glossary_terms WHERE term_en = 'Deepfake';
INSERT INTO lesson_terms (lesson_id, term_id) SELECT CAST('1b8be941-9093-59b1-80e2-20bbcaf793df' AS UUID), id FROM glossary_terms WHERE term_en = 'Provenance';
INSERT INTO quizzes (id, lesson_id) VALUES ('cb1e8fca-08ac-5eaf-b710-cd73a7b516cc', '1b8be941-9093-59b1-80e2-20bbcaf793df') ON CONFLICT (id) DO NOTHING;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('57150a79-d5e3-56df-b192-bdf815a7df33', 'cb1e8fca-08ac-5eaf-b710-cd73a7b516cc', 1, 'ما التزييف العميق (Deepfake)؟', 'قد يُستخدم في الاحتيال أو التضليل أو الإساءة.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '57150a79-d5e3-56df-b192-bdf815a7df33';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('c21454b3-e7d6-571a-b103-33c5c61f7396', '57150a79-d5e3-56df-b192-bdf815a7df33', 1, 'ملف مضغوط', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('1ea13882-a09f-57ce-8a0d-7fafa5b75628', '57150a79-d5e3-56df-b192-bdf815a7df33', 2, 'لغة برمجة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2339da70-793c-5d80-93d0-4724aa7f7cb4', '57150a79-d5e3-56df-b192-bdf815a7df33', 3, 'نوع من الشبكات', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('e71adf50-4495-526a-8999-5d5c2abf194e', '57150a79-d5e3-56df-b192-bdf815a7df33', 4, 'محتوى صوتي أو مرئي مصنوع أو معدل بالذكاء الاصطناعي ليبدو حقيقياً', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('d5e0de79-1944-52ce-a442-05177b1679fa', 'cb1e8fca-08ac-5eaf-b710-cd73a7b516cc', 2, 'وصلتك رسالة صوتية من "قريب" تطلب مالاً عاجلاً. ما التصرف الأنسب؟', 'قد يُستنسخ الصوت، والتحقق عبر قناة معروفة يحميك.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = 'd5e0de79-1944-52ce-a442-05177b1679fa';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('75e8f721-26a1-522a-a597-dc773c855d08', 'd5e0de79-1944-52ce-a442-05177b1679fa', 1, 'تحويل المبلغ فوراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('5adb3419-8240-5d35-996d-f3770fc52e19', 'd5e0de79-1944-52ce-a442-05177b1679fa', 2, 'نشر الرسالة', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('2ad4e23c-b3c6-58c2-bf15-78b77dc01e99', 'd5e0de79-1944-52ce-a442-05177b1679fa', 3, 'الاتصال به على رقمه المعروف للتأكد قبل أي تحويل', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('742089cf-6c50-5442-8bdb-46e7ea8fe396', 'd5e0de79-1944-52ce-a442-05177b1679fa', 4, 'الرد بكلمات مرورك', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO questions (id, quiz_id, position, prompt_ar, explanation_ar) VALUES ('934ca998-a03b-5974-903c-5ff6043baf37', 'cb1e8fca-08ac-5eaf-b710-cd73a7b516cc', 3, 'هل غياب العلامات الظاهرة على التزييف يثبت أن المحتوى حقيقي؟', 'الاعتماد على العلامات الظاهرة وحدها غير كافٍ.') ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, prompt_ar = EXCLUDED.prompt_ar, explanation_ar = EXCLUDED.explanation_ar;
UPDATE answer_options SET is_correct = FALSE WHERE question_id = '934ca998-a03b-5974-903c-5ff6043baf37';
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('d68bcf14-a823-5d4f-8330-9d6e35fb02c9', '934ca998-a03b-5974-903c-5ff6043baf37', 1, 'نعم دائماً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3a48de61-eb93-5a12-b0c2-f427351eb116', '934ca998-a03b-5974-903c-5ff6043baf37', 2, 'نعم إذا كان فيديو قصيراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('12db9c17-b9fd-5eea-bec9-877c4fdb0510', '934ca998-a03b-5974-903c-5ff6043baf37', 3, 'نعم إذا انتشر كثيراً', FALSE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;
INSERT INTO answer_options (id, question_id, position, text_ar, is_correct) VALUES ('3940b88e-6fac-5f84-96f7-4ca02db47d24', '934ca998-a03b-5974-903c-5ff6043baf37', 4, 'لا، فالتقنيات تتحسن ويجب التحقق من المصدر', TRUE) ON CONFLICT (id) DO UPDATE SET position = EXCLUDED.position, text_ar = EXCLUDED.text_ar, is_correct = EXCLUDED.is_correct;

COMMIT;
