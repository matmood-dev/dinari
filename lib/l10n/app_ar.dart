import 'package:flutter/material.dart';
import 'app_localizations.dart';

class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr() : super(const Locale('ar'));

  @override
  String get appName => 'ديناري';
  @override
  String get user => 'مستخدم';

  @override
  String get greetingMorning => 'صباح الخير';
  @override
  String get greetingAfternoon => 'مساء الخير';
  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String get navDashboard => 'الرئيسية';
  @override
  String get navTransactions => 'المعاملات';
  @override
  String get navAnalytics => 'التحليلات';
  @override
  String get navSettings => 'الإعدادات';

  @override
  String get totalBalance => 'الرصيد الإجمالي';
  @override
  String get income => 'الدخل';
  @override
  String get expenses => 'المصروفات';
  @override
  String get recentTransactions => 'المعاملات الأخيرة';
  @override
  String get seeAll => 'عرض الكل';
  @override
  String get noTransactionsYet => 'لا توجد معاملات بعد';
  @override
  String get tapToAddFirst => 'اضغط + لإضافة أول معاملة';
  @override
  String get transactionDeleted => 'تم حذف المعاملة';
  @override
  String get deleteTransaction => 'حذف المعاملة';
  @override
  String get deleteTransactionConfirm => 'هل أنت متأكد أنك تريد حذف هذه المعاملة؟';
  @override
  String get cancel => 'إلغاء';
  @override
  String get delete => 'حذف';

  @override
  String get welcomeBack => 'مرحباً بعودتك';
  @override
  String get signInToAccount => 'سجّل الدخول إلى حسابك';
  @override
  String get email => 'البريد الإلكتروني';
  @override
  String get enterEmail => 'أدخل بريدك الإلكتروني';
  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';
  @override
  String get enterValidEmail => 'أدخل بريداً إلكترونياً صالحاً';
  @override
  String get password => 'كلمة المرور';
  @override
  String get enterPassword => 'أدخل كلمة المرور';
  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';
  @override
  String get passwordMinLength => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
  @override
  String get signIn => 'تسجيل الدخول';
  @override
  String get dontHaveAccount => 'ليس لديك حساب؟ ';
  @override
  String get signUp => 'إنشاء حساب';
  @override
  String get invalidEmailOrPassword => 'بريد إلكتروني أو كلمة مرور غير صحيحة';
  @override
  String get errorOccurred => 'حدث خطأ. يرجى المحاولة مرة أخرى.';

  @override
  String get createAccount => 'إنشاء حساب';
  @override
  String get startTracking => 'ابدأ في تتبع أموالك';
  @override
  String get fullName => 'الاسم الكامل';
  @override
  String get enterFullName => 'أدخل اسمك الكامل';
  @override
  String get nameRequired => 'الاسم مطلوب';
  @override
  String get amountRequired => 'المبلغ مطلوب';
  @override
  String get createPassword => 'إنشاء كلمة مرور';
  @override
  String get confirmPassword => 'تأكيد كلمة المرور';
  @override
  String get confirmPasswordHint => 'أكّد كلمة المرور';
  @override
  String get pleaseConfirmPassword => 'يرجى تأكيد كلمة المرور';
  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';
  @override
  String get accountAlreadyExists => 'يوجد حساب بهذا البريد الإلكتروني بالفعل.';
  @override
  String get accountCreated => 'تم إنشاء الحساب بنجاح! جارٍ تسجيل الدخول...';
  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get transactions => 'المعاملات';
  @override
  String get all => 'الكل';
  @override
  String get incomeOnly => 'الدخل فقط';
  @override
  String get expensesOnly => 'المصروفات فقط';
  @override
  String get filterTransactions => 'تصفية المعاملات';
  @override
  String get allTransactions => 'جميع المعاملات';

  @override
  String get addTransaction => 'إضافة معاملة';
  @override
  String get expense => 'مصروف';
  @override
  String get amount => 'المبلغ';
  @override
  String get title => 'العنوان';
  @override
  String get enterTitle => 'أدخل العنوان';
  @override
  String get category => 'الفئة';
  @override
  String get date => 'التاريخ';
  @override
  String get noteOptional => 'ملاحظة (اختياري)';
  @override
  String get addNote => 'أضف ملاحظة...';

  @override
  String get analytics => 'التحليلات';
  @override
  String get yourFinancialInsights => 'رؤى مالية شخصية';
  @override
  String get week => 'أسبوع';
  @override
  String get month => 'شهر';
  @override
  String get year => 'سنة';
  @override
  String get spendingOverview => 'نظرة عامة على الإنفاق';
  @override
  String get byCategory => 'حسب الفئة';
  @override
  String get incomeVsExpenses => 'الدخل مقابل المصروفات';
  @override
  String netSavings(String amount) => 'صافي التوفير: $amount';
  @override
  String get noDataAvailable => 'لا تتوفر بيانات';
  @override
  String get monday => 'إثنين';
  @override
  String get tuesday => 'ثلاثاء';
  @override
  String get wednesday => 'أربعاء';
  @override
  String get thursday => 'خميس';
  @override
  String get friday => 'جمعة';
  @override
  String get saturday => 'سبت';
  @override
  String get sunday => 'أحد';

  @override
  String get settings => 'الإعدادات';
  @override
  String get account => 'الحساب';
  @override
  String get profile => 'الملف الشخصي';
  @override
  String get editYourProfile => 'تعديل ملفك الشخصي';
  @override
  String get security => 'الأمان';
  @override
  String get changePassword => 'تغيير كلمة المرور';
  @override
  String get notifications => 'الإشعارات';
  @override
  String get comingSoon => 'قريباً';
  @override
  String get preferences => 'التفضيلات';
  @override
  String get language => 'اللغة';
  @override
  String get english => 'الإنجليزية';
  @override
  String get arabic => 'العربية';
  @override
  String get data => 'البيانات';
  @override
  String get exportData => 'تصدير البيانات';
  @override
  String get exportFailed => 'فشل تصدير البيانات. يرجى المحاولة مرة أخرى.';
  @override
  String get downloadCsv => 'تحميل CSV';
  @override
  String get backup => 'النسخ الاحتياطي';
  @override
  String get cloudBackup => 'نسخ احتياطي سحابي';
  @override
  String get restore => 'استعادة';
  @override
  String get restoreFromBackup => 'استعادة من نسخة احتياطية';
  @override
  String get about => 'حول';
  @override
  String get aboutDinari => 'حول ديناري';
  @override
  String get version => 'الإصدار 1.0.0';
  @override
  String get rateApp => 'تقييم التطبيق';
  @override
  String get leaveReview => 'ترك تقييم';
  @override
  String get helpSupport => 'المساعدة والدعم';
  @override
  String get getHelp => 'الحصول على مساعدة';
  @override
  String get signOut => 'تسجيل الخروج';
  @override
  String get currency => 'العملة';
  @override
  String get selectCurrency => 'اختر العملة';
  @override
  String get darkMode => 'الوضع الداكن';
  @override
  String get on => 'مفعّل';
  @override
  String get off => 'معطّل';

  @override
  String get editProfile => 'تعديل الملف الشخصي';
  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي بنجاح';
  @override
  String get failedToUpdateProfile => 'فشل تحديث الملف الشخصي';
  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get securityTitle => 'الأمان';
  @override
  String get changePasswordTitle => 'تغيير كلمة المرور';
  @override
  String get updatePasswordRegularly => 'قم بتحديث كلمة المرور بانتظام للحفاظ على أمان حسابك';
  @override
  String get currentPassword => 'كلمة المرور الحالية';
  @override
  String get enterCurrentPassword => 'أدخل كلمة المرور الحالية';
  @override
  String get currentPasswordRequired => 'كلمة المرور الحالية مطلوبة';
  @override
  String get newPassword => 'كلمة المرور الجديدة';
  @override
  String get enterNewPassword => 'أدخل كلمة المرور الجديدة';
  @override
  String get newPasswordRequired => 'كلمة المرور الجديدة مطلوبة';
  @override
  String get confirmNewPassword => 'تأكيد كلمة المرور الجديدة';
  @override
  String get confirmNewPasswordHint => 'أكّد كلمة المرور الجديدة';
  @override
  String get pleaseConfirmNewPassword => 'يرجى تأكيد كلمة المرور';
  @override
  String get updatePassword => 'تحديث كلمة المرور';
  @override
  String get passwordUpdated => 'تم تحديث كلمة المرور بنجاح';
  @override
  String get currentPasswordIncorrect => 'كلمة المرور الحالية غير صحيحة';
  @override
  String get failedToUpdatePassword => 'فشل تحديث كلمة المرور. يرجى المحاولة مرة أخرى.';

  @override
  String get notificationsTitle => 'الإشعارات';
  @override
  String get comingSoonTitle => 'قريباً';
  @override
  String get notificationsDescription => 'إشعارات الدفع للتنبيهات على المعاملات، وتذكيرات الميزانية، وتحديثات الحساب قادمة.';
  @override
  String get stayTuned => 'ترقبوا!';

  @override
  String get categorySalary => 'الراتب';
  @override
  String get categoryBonuses => 'المكافآت';
  @override
  String get categoryFreelance => 'عمل حر';
  @override
  String get categoryBusinessProfits => 'أرباح الأعمال';
  @override
  String get categoryInvestmentIncome => 'دخل الاستثمارات';
  @override
  String get categoryBenefits => 'المزايا';
  @override
  String get categoryGovernmentAssistance => 'المساعدة الحكومية';
  @override
  String get categoryOtherIncome => 'دخل آخر';
  @override
  String get categoryHousing => 'السكن';
  @override
  String get categoryTelecom => 'الاتصالات';
  @override
  String get categoryTransportation => 'المواصلات';
  @override
  String get categoryFood => 'الطعام';
  @override
  String get categoryGroceries => 'البقالية';
  @override
  String get categoryHealthWellness => 'الصحة والعافية';
  @override
  String get categoryInsurance => 'التأمين';
  @override
  String get categoryDebtPayments => 'سداد الديون';
  @override
  String get categoryPersonalLifestyle => 'أسلوب الحياة الشخصي';
  @override
  String get categoryEntertainment => 'الترفيه';
  @override
  String get categoryFamilyDependents => 'الأسرة والمعالين';
  @override
  String get categorySavingsInvestments => 'التوفير والاستثمارات';
  @override
  String get categoryGiftsDonations => 'الهبات والتبرعات';
  @override
  String get categoryMiscellaneous => 'متنوع';

  @override
  String get january => 'يناير';
  @override
  String get february => 'فبراير';
  @override
  String get march => 'مارس';
  @override
  String get april => 'أبريل';
  @override
  String get may => 'مايو';
  @override
  String get june => 'يونيو';
  @override
  String get july => 'يوليو';
  @override
  String get august => 'أغسطس';
  @override
  String get september => 'سبتمبر';
  @override
  String get october => 'أكتوبر';
  @override
  String get november => 'نوفمبر';
  @override
  String get december => 'ديسمبر';

  @override
  String get thisMonth => 'هذا الشهر';
  @override
  String get lastMonth => 'الشهر الماضي';
  @override
  String get spendingSummary => 'ملخص الإنفاق';
  @override
  String get topCategories => 'أعلى الفئات';
  @override
  String get noSpendingYet => 'لا يوجد إنفاق بعد';
  @override
  String get savingsRate => 'معدل التوفير';
  @override
  String get monthlyTrend => 'الاتجاه الشهري';
  @override
  String get thisWeek => 'هذا الأسبوع';
  @override
  String get quickOverview => 'نظرة عامة سريعة';
  @override
  String get totalThisMonth => 'الإجمالي هذا الشهر';
  @override
  String get totalLastMonth => 'الإجمالي الشهر الماضي';
  @override
  String get comparedToLastMonth => 'مقارنة بالشهر الماضي';
  @override
  String get noIncomeYet => 'لا يوجد دخل بعد';
}
