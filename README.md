# NexuseCore | تقارير المواقع

تطبيق Flutter مستقل لمهندس الموقع. يبدأ بالعربية من اليمين إلى اليسار، ويمكن التبديل إلى الإنجليزية. ينشئ المهندس تقريرًا يدويًا أو يراجع اقتراحًا مبنيًا على نص اليوم، ويضيف صورًا ثم يحفظ مسودة أو يرسل التقرير للمراجعة. لا يُرسل اقتراح الذكاء الاصطناعي تلقائيًا.

## استلام المشروع

اسم المستودع المقترح: `nexusecore-site-reports-app`. ملف الـ bundle يحتوي على فرع `main` بأول commit، ولا يحتاج إلى المستودع الخلفي كي يُستنسخ. بعد إنشاء مستودع GitHub خاص وفارغ:

```sh
git clone -b main ./nexusecore-site-reports-app.bundle nexusecore-site-reports-app
cd nexusecore-site-reports-app
git push https://github.com/ACCOUNT/nexusecore-site-reports-app.git main
```

## المتطلبات والتشغيل

- Flutter **3.44.9 / Dart 3.12.2**. استخدم هذه النسخة مع ملف `pubspec.lock`؛ توليد Freezed المتاح هنا لا يعمل كما هو على Dart 3.14.
- Android: JDK 17، Android SDK 36 وNDK `28.2.13676358` مع `flutter doctor -v`. حد التطبيق Android API 23؛ الإملاء المحلي على Android 12 فأحدث عند توفر خدمة التعرف المحلية وحزمة اللغة.
- iOS: macOS وXcode ومشروع Runner موقّع عند التشغيل على جهاز فعلي. الحد الأدنى iOS 15. يحتاج الجهاز إلى التعرف المحلي باللغة المطلوبة.
- شغّل بوابة NexuseCore على فرع `feature/site-reports` مع M0–M4 وإضافة `GET /api/v1/site-reports/me/engineer`. البوابة في Compose المحلي على المنفذ `7000`. فعّل وحدة SiteReports ومفتاح `SiteReports.DailyReports`، اربط المستخدم بملف مهندس الموقع، وامنحه `Reports.View` و`Reports.Create` و`Reports.Submit` ضمن `SiteReports`. تحتاج قراءة المشاريع إلى تكامل Trade وصلاحيات المستخدم فيه. لا يحتاج المهندس إلى `Engineers.Manage`.

```sh
flutter --version
flutter pub get --enforce-lockfile
flutter gen-l10n
dart run build_runner build
flutter analyze
flutter test
flutter devices
flutter run -d <ANDROID_EMULATOR_ID> --dart-define=API_BASE_URL=http://10.0.2.2:7000
flutter run -d <IOS_SIMULATOR_ID> --dart-define=API_BASE_URL=http://localhost:7000
flutter run -d <DEVICE_ID> --dart-define=API_BASE_URL=https://<YOUR_GATEWAY_HOST>
```

القيمة الافتراضية `http://10.0.2.2:7000` على Android و`http://localhost:7000` على iOS والويب. هذه القيم للمحاكيات والتطوير المحلي. استخدم عنوان HTTPS الصحيح لبوابة المستأجر على جهاز حقيقي، وليس عنوان خدمة SiteReports. إعداد `ALLOW_DEV_HTTP=true` متاح في debug فقط لعنوان شبكة تطوير خاص عند الحاجة. لا تستخدم عليه بيانات حقيقية. حسابات الديمو التي تمر بتحقق بريد OTP غير مدعومة. للإنتاج جهّز توقيع Android في `android/key.properties` أو Xcode لإصدار iOS، وليس مفتاح التطوير.

## تجربة الويب بدون الباك إند

هذه تجربة تطوير وليست قناة نشر بديلة للموبايل. الخادم المحلي يستخدم بيانات وهمية فقط، ويعمل على `127.0.0.1`:

```sh
flutter build web --dart-define=API_BASE_URL=/ --no-web-resources-cdn --no-wasm-dry-run
python3 tool/smoke_gateway.py --port 8081
```

افتح `http://127.0.0.1:8081` واستخدم `engineer` / `fixture-password`. تدفق الويب لا يتجاوز reCAPTCHA في البوابة الحقيقية؛ الخادم الوهمي للتجربة المحلية فقط. الويب لا يدعم الإملاء المحلي أو FCM في M5.

## ما يجب تجربته على حساب مهندس حقيقي

1. سجّل الدخول واختر مشروعًا، ثم أنشئ مسودة يدويًا وأعد فتحها. اختبر حسابًا غير مرتبط لترى رسالة طلب الربط من المسؤول.
2. جرّب تكوين مسودة من الإملاء العربي والنص، ثم راجع العلامات الصفراء وعدّل البيانات. إذا لم تتوفر خدمة AI أو الرصيد، أكمل يدويًا. اختبر البحث في سجل الموقع وHR وإضافة اسم ومهنة يدويًا.
3. بعد تحميل المشاريع والملف الشخصي مرة واحدة، أنشئ مسودة بلا اتصال، أضف صورة واطلب الإرسال. أغلق التطبيق وأعد فتحه. عند عودة الاتصال في أثناء فتح التطبيق، تحقق من وصول تقرير واحد، ثم اختبر رفضه من لوحة الويب وتعديله وإرساله مرة أخرى.
4. جرّب الكاميرا وعرض الصورة من شاشة التفاصيل. اختبار FCM على أجهزة فعلية يحتاج إعداد Firebase والـ API الموضحين في [عقد التكامل](docs/integration.md#fcm).

## الملفات

| المسار | المحتوى |
| --- | --- |
| `lib/app`, `lib/core` | التوجيه وحقن الاعتمادات والثيم، Result/Failure، Drift، والمكونات المشتركة |
| `lib/features/auth` | تسجيل الدخول وJWT وتحديث الجلسة والتخزين الآمن وترويسة المستأجر |
| `lib/features/reports` | التقارير والتصفية، المحرر، AI والمرفقات وطابور المزامنة |
| `lib/features/push` | FCM وتسجيل رمز الجهاز، معطّل افتراضيًا |
| `lib/l10n` | العربية والإنجليزية عبر `gen_l10n` |
| `android`, `ios`, `web` | منصات التشغيل |
| `test`, `tool` | اختبارات Dart وخادم تجربة محلي |

## حدود الإصدار

المسودات والصور غير المرفوعة محفوظة في مساحة التطبيق، أو في تخزين المتصفح عند اختباره، ومنفصلة بحسب البوابة والمستأجر والحساب. لا تمسح بيانات التطبيق أو المتصفح وفيه طلب غير متزامن. المزامنة في المقدمة فقط. لا تُكرر عملية إنشاء أو رفع تلقائيًا إذا لم يؤكد الخادم النتيجة، لأن الـ API لا يملك مفتاح idempotency. افحص النظام قبل حذف النسخة المحلية أو تكرار العملية. لا يستبدل التطبيق نسخة الخادم عند اختلاف الـ revision.

لتكرار اختبار المتصفح الآلي بعد بناء الويب، استخدم `python3 -m pip install playwright`، ثم `CHROME=/path/to/google-chrome python3 tool/smoke_browser.py`. الاختبار يشغّل خادم البيانات الوهمية تلقائيًا، ويغطي تسجيل الدخول، تبديل اللغة، مراجعة اقتراح AI واستعادة طلب الإرسال بعد إعادة التحميل.
