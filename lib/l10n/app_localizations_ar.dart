// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'تقارير المواقع';

  @override
  String get brand => 'NEXUSECORE';

  @override
  String get loginTitle => 'دخول المهندس';

  @override
  String get loginIntro => 'اكتب تقرير الموقع واحفظه حتى لو انقطع الإنترنت.';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'دخول';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get language => 'English';

  @override
  String get homeTitle => 'تقاريري';

  @override
  String get homeIntro => 'تابع تقارير الموقع اليومية من المسودة إلى الاعتماد.';

  @override
  String get newReport => 'تقرير جديد';

  @override
  String get localDrafts => 'المسودات على الجهاز';

  @override
  String get serverReports => 'التقارير على النظام';

  @override
  String get noReports => 'لا توجد تقارير مطابقة.';

  @override
  String get localOnly => 'على الجهاز فقط';

  @override
  String get savedRemote => 'مسودة على النظام';

  @override
  String get queuedSave => 'بانتظار الحفظ على النظام';

  @override
  String get queuedSubmit => 'بانتظار الإرسال';

  @override
  String get savedLocal => 'حُفظ على الجهاز.';

  @override
  String get queuedMessage =>
      'حُفظ الطلب. ستتم المزامنة عندما يتصل التطبيق بالنظام.';

  @override
  String get savedMessage => 'حُفظت المسودة على النظام.';

  @override
  String get submittedMessage => 'أُرسل التقرير للمراجعة.';

  @override
  String get queueInfo =>
      'يبقى الطلب على الجهاز حتى تنجح المزامنة. افتح التطبيق عند عودة الاتصال.';

  @override
  String get cancelQueue => 'إلغاء الانتظار ومتابعة التحرير';

  @override
  String get retrySync => 'حاول المزامنة الآن';

  @override
  String get draftStatus => 'مسودة';

  @override
  String get submittedStatus => 'قيد المراجعة';

  @override
  String get approvedStatus => 'معتمد';

  @override
  String get returnedTitle => 'أُعيد للمراجعة';

  @override
  String get allStatuses => 'كل الحالات';

  @override
  String get allProjects => 'كل المشاريع';

  @override
  String get filter => 'تصفية';

  @override
  String get clearFilters => 'مسح التصفية';

  @override
  String get fromDate => 'من تاريخ';

  @override
  String get toDate => 'إلى تاريخ';

  @override
  String get loadMore => 'عرض المزيد';

  @override
  String get refresh => 'تحديث';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get close => 'إغلاق';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get add => 'إضافة';

  @override
  String get apply => 'تطبيق';

  @override
  String get requiredValue => 'هذا الحقل مطلوب.';

  @override
  String get draftTitle => 'مسودة تقرير الموقع';

  @override
  String get reportDetails => 'تفاصيل التقرير';

  @override
  String get project => 'المشروع';

  @override
  String get chooseProject => 'اختر المشروع';

  @override
  String get reportDate => 'تاريخ التقرير';

  @override
  String get engineer => 'مهندس الموقع';

  @override
  String get noProjects => 'لا توجد مشاريع متاحة. أعد المحاولة بعد الاتصال.';

  @override
  String get identityWait => 'يلزم الاتصال أول مرة لجلب ملف المهندس.';

  @override
  String get notLinked =>
      'حسابك غير مرتبط بملف مهندس موقع. اطلب من مسؤول النظام ربطه.';

  @override
  String get transcriptTitle => 'الملاحظات الأولية';

  @override
  String get transcriptIntro =>
      'اكتب ما حدث أو استخدم الإملاء على الجهاز. يظل النص هنا ما لم تطلب اقتراحًا بالذكاء الاصطناعي.';

  @override
  String get transcript => 'اكتب وصف يوم العمل';

  @override
  String get record => 'إملاء صوتي';

  @override
  String get stopRecord => 'إيقاف الإملاء';

  @override
  String get speechUnavailable =>
      'الإملاء المحلي بهذه اللغة غير متاح. تحقّق من الإذن وحزمة اللغة، أو اكتب النص.';

  @override
  String get aiDraft => 'اقتراح مسودة بالذكاء الاصطناعي';

  @override
  String get aiConfirm =>
      'سيُرسل النص إلى خدمة الذكاء الاصطناعي، وقد تُخصم وحدات من رصيد الشركة. إذا نجح الطلب، سيحل الاقتراح محل بيانات النموذج الحالية، دون مساس بالصور أو المشروع أو التاريخ.';

  @override
  String get aiReviewTitle => 'راجع اقتراح الذكاء الاصطناعي';

  @override
  String get lowConfidence => 'تحقّق من هذا الحقل';

  @override
  String get reviewHint =>
      'الحقول الملوّنة تحتاج مراجعة. تأكد أيضًا من بقية البيانات قبل الحفظ أو الإرسال.';

  @override
  String get reviewDone => 'راجعت بيانات الاقتراح';

  @override
  String get summaryTitle => 'ملخص اليوم';

  @override
  String get manpower => 'عدد العمال';

  @override
  String get weather => 'الطقس';

  @override
  String get notes => 'ملاحظات عامة';

  @override
  String get workItems => 'الأعمال المنجزة';

  @override
  String get workers => 'العمال المسجلون';

  @override
  String get materials => 'المواد المستلمة';

  @override
  String get issues => 'المشاكل والمعوقات';

  @override
  String get title => 'العنوان';

  @override
  String get details => 'التفاصيل';

  @override
  String get workerName => 'اسم العامل';

  @override
  String get workerTrade => 'المهنة';

  @override
  String get workerSourceLocal => 'سجل الموقع';

  @override
  String get workerSourceHr => 'الموارد البشرية';

  @override
  String get workerSourceManual => 'إدخال يدوي';

  @override
  String get workerSearch => 'ابحث عن عامل';

  @override
  String get workerSearchIntro =>
      'ابحث في سجل الموقع والموارد البشرية، أو أضف عاملًا يدويًا.';

  @override
  String get search => 'بحث';

  @override
  String get noMatches => 'لا توجد نتائج.';

  @override
  String get materialName => 'اسم المادة';

  @override
  String get quantity => 'الكمية';

  @override
  String get unit => 'الوحدة';

  @override
  String get severity => 'الخطورة';

  @override
  String get low => 'منخفضة';

  @override
  String get medium => 'متوسطة';

  @override
  String get high => 'عالية';

  @override
  String get critical => 'حرجة';

  @override
  String get issueStatus => 'حالة المشكلة';

  @override
  String get issueOpen => 'مفتوحة';

  @override
  String get issueResolved => 'تم الحل';

  @override
  String get photos => 'صور الموقع';

  @override
  String get photoHint => 'حتى ١٠ صور محلية لكل مسودة، بحد ١٠ ميغابايت للصورة.';

  @override
  String get photoInvalid => 'الصورة غير مدعومة أو تتجاوز الحد المسموح.';

  @override
  String get camera => 'الكاميرا';

  @override
  String get gallery => 'اختيار صورة';

  @override
  String get attachment => 'مرفق';

  @override
  String get attachmentPreviewUnavailable => 'المعاينة متاحة للصور فقط.';

  @override
  String get removePhoto => 'حذف الصورة المحلية';

  @override
  String get saveDraft => 'حفظ المسودة';

  @override
  String get submit => 'إرسال للمراجعة';

  @override
  String get submitConfirm =>
      'بعد الإرسال لن تعدّل التقرير إلا إذا أُعيد إليك. إذا كنت دون اتصال، سيُرسل عند عودة المزامنة.';

  @override
  String get invalidDraft =>
      'اختر مشروعًا، وأدخل عدد عمال صحيحًا، وأكمل الحقول المطلوبة قبل الإرسال أو الحفظ على النظام.';

  @override
  String get discardLocal => 'حذف النسخة المحلية';

  @override
  String get discardConfirm =>
      'ستُحذف هذه النسخة وصورها التي لم تُرفع من هذا الجهاز. لا يُحذف شيء من النظام.';

  @override
  String get userSignedOut => 'تم تسجيل الخروج من الجهاز.';

  @override
  String get networkError =>
      'تعذّر الاتصال بالنظام. تبقى بيانات المسودة المحفوظة على الجهاز.';

  @override
  String get authError =>
      'تعذّر تسجيل الدخول، أو انتهت الجلسة. تحقق من بيانات الحساب وحاول مجددًا.';

  @override
  String get forbiddenError => 'هذا الحساب لا يملك الصلاحية المطلوبة.';

  @override
  String get missingError => 'هذا العنصر غير متاح.';

  @override
  String get conflictError =>
      'تغيّرت النسخة على النظام. راجع التقرير على النظام قبل إعادة المحاولة. نسختك المحلية لم تُستبدل.';

  @override
  String get idempotencyConflictError =>
      'توقفت المزامنة لأن النظام وجد بيانات مختلفة لمفتاح الطلب نفسه. راجع النظام قبل تكرار العملية.';

  @override
  String get invalidError =>
      'لم يقبل النظام البيانات. راجع الحقول وحاول مجددًا.';

  @override
  String get creditsError =>
      'رصيد الذكاء الاصطناعي غير كافٍ. يمكنك إكمال التقرير يدويًا.';

  @override
  String get serviceError => 'الخدمة غير متاحة الآن. حاول لاحقًا.';

  @override
  String get storageError =>
      'تعذّر حفظ أو قراءة البيانات على الجهاز. لا تغلق التطبيق قبل المحاولة مرة أخرى.';

  @override
  String get uncertainWrite =>
      'لم يؤكد النظام نتيجة العملية. توقفت المزامنة منعًا للتكرار. راجع التقارير أو المرفقات في النظام قبل حذف النسخة المحلية أو تكرار العملية.';

  @override
  String get demoError =>
      'حسابات التجربة التي تحتاج إلى تحقق بالبريد غير مدعومة في هذا التطبيق.';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get enableNotifications => 'تفعيل إشعارات التقارير';

  @override
  String get notificationsReady => 'تم تفعيل إشعارات التقارير.';

  @override
  String get notificationsUnavailable =>
      'لم يتم تفعيل الإشعارات. تحقق من الإذن وإعدادات النظام.';

  @override
  String get reportChanged => 'تغيّرت حالة أحد التقارير.';

  @override
  String get openReport => 'عرض التقرير';

  @override
  String get unsavedWarning => 'أُدخلت تعديلات لم يستطع الجهاز حفظها.';
}
