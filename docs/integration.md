# عقد تكامل M5

## Gateway

- تسجيل الدخول: `POST /api/v1/auth/login` بالجسم `username`, `password`, `rememberMe`. على الموبايل تُضبط `X-Client-Type: mobile` لاستلام `refreshToken`. التحديث عبر `POST /api/v1/auth/refresh` والإلغاء عبر `POST /api/v1/auth/revoke`.
- استدعاءات SiteReports تذهب إلى نفس أصل البوابة عبر `Authorization: Bearer <JWT>` و`X-Tenant-Id`. يُفك غلاف `isSuccess` و`data`. التطبيق لا يرسل `X-Tenant-Override`.
- `GET /api/v1/site-reports/me/engineer` تحت `Reports.Create`: `data.id` هو SiteEngineer.id، وليس HR EmployeeId. غياب الربط يعيد 404 (`SITE_REPORTS_ENGINEER_PROFILE_NOT_LINKED`). دون اتصال في أول مرة يمكن كتابة البيانات محليًا، لكن اختيار المشروع والإرسال يحتاجان تحميل خيارات المشروع وملف المهندس أولًا.
- المسودات: `POST /reports` يرسل `{projectId, engineerId, draft}` تحت بادئة `/api/v1/site-reports`. التعديل `PUT /reports/{id}` يرسل `{revision, draft}`. الإرسال `POST /reports/{id}/submit` يرسل `{revision}`. الحالات `Draft`, `Submitted`, `Approved`. الرفض يعيد الحالة إلى `Draft` ويظهر `lastRejectionReason`.
- AI: `POST /reports/ai-draft` يرسل `{text}` فقط. ملاحظات المصدر لا تدخل جسم التقرير. توضح JSON Pointers مواضع المراجعة. معالجة 402 تعطي خيار المتابعة يدويًا. لا تُحفظ Confidence flags على الخادم في M3؛ تُحفظ على هذا الجهاز مع المسودة.
- الصور: `POST /reports/{id}/attachments` بنوع `multipart/form-data` وحقلي `revision` و`file`. يستخدم التطبيق الـ revision الجديد بعد كل رفع. `GET /reports/{id}/attachments/{attachmentId}` للمعاينة مع المصادقة؛ التطبيق لا يضع صور التقارير في كاش الصور العامة. لا يتضمن M5 عارض PDF مدمجًا.

## FCM

وحدة FCM معطلة افتراضيًا. بعد إعداد Firebase، ضع `google-services.json` في `android/app/`، وأضف `GoogleService-Info.plist` إلى target Runner داخل Xcode، ثم فعّل Push Notifications وسجّل APNs في Firebase لمعرّف التطبيق الموقّع. معرّف Android الافتراضي `com.nexusecore.nexusecore_site_reports_app` ومعرّف iOS هو `com.nexusecore.nexusecoreSiteReportsApp`. شغّل الموبايل باستخدام `--dart-define=ENABLE_FCM=true` بعد تطبيق العقد الآتي في M6. لا تضف مفاتيح APNs أو حساب خدمة Firebase إلى التطبيق أو إلى Git.

- `PUT /api/v1/site-reports/devices/{installationId}` مع `{ "token": "<FCM token>", "platform": "android" | "ios" }`. يرد `200` بغلاف `isSuccess: true`. استخرج المستأجر والمستخدم من JWT وحده. اربط رمز الجهاز بمستخدم واحد فقط، وحدّثه عند الدوران وسجّل وقت آخر ظهور.
- `DELETE /api/v1/site-reports/devices/{installationId}` يلغي التسجيل للمستخدم المصادق عليه دون جسم (`204`). التطبيق يحاول الإلغاء عند الخروج ثم يحذف الرمز من الجهاز. لا يمكن ضمان وصول الإلغاء بعيدًا عن الشبكة؛ يلزم أن ينهي الخادم الرموز غير الصالحة أو القديمة.
- جسر خلفي يُحوّل حدث اعتماد أو رفض التقرير إلى FCM للمستخدم المخوّل. ضع في `data` قيمًا نصية: `type` = `report.approved` أو `report.rejected`، و`reportId`, `tenantId`, `userId`. اكتفِ برسالة عامة على شاشة القفل مثل "تغيّرت حالة تقرير". لا تضع أسماء مشاريع أو سبب الرفض فيها. التطبيق لا يفتح الرسالة إن لم تطابق الحساب الحالي. SignalR وتغذية النظام لا يرسلان FCM وحدهما.

## التخزين وإصدارات الويب

SQLite الأصلي يستخدم مساحة التطبيق وعزل النظام؛ محتوى المسودة ليس قاعدة بيانات مشفرة بحد ذاته. Android يعطل نسخ بيانات التطبيق الاحتياطي. في إنتاج يحتاج منع نسخ iOS أو تشفير بيانات التقارير على الجهاز، راجع سياسة الأجهزة قبل النشر. الويب للتجربة فقط؛ المخزن الآمن فيه WebCrypto، ويحتاج HTTPS أو loopback وتخزينًا دائمًا. لا يعتبر التطبيق المخزن المؤقت في الذاكرة تخزينًا صالحًا.

ملفا الويب المرفقان من [sqlite3.dart 3.5.2](https://github.com/simolus3/sqlite3.dart/releases/tag/sqlite3-3.5.2) و[Drift 2.34.4](https://github.com/simolus3/drift/releases/tag/drift-2.34.4). حدّثهما عند تغيير النسخ المقفلة:

```
13d3f11d05b39ba0618a7115fb41640a5d48b6300f5d3f325f554b42bd6688a4  web/sqlite3.wasm
104bc207d4a3a0b70fc249fcd91d72b558cf7a8677fe49b41cafffe22a5144f4  web/drift_worker.js
```
