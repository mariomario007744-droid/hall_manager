// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get splashTitle => 'قاعة المحاضرات الذكية';

  @override
  String get splashTagline => 'مساحات أذكى، تعلّم أفضل.';

  @override
  String get splashFooter => 'تبدأ القاعة الأذكى من هنا.';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get smarterSpaces => 'مساحات أذكى';

  @override
  String get onboardingControlTitle => 'تحكم ذكي';

  @override
  String get onboardingControlDesc => 'تحكم في جميع أجهزة القاعة من مكان واحد.';

  @override
  String get onboardingAutomationTitle => 'أتمتة ذكية';

  @override
  String get onboardingAutomationDesc =>
      'شغّل الإضاءة والتهوية تلقائياً حسب إشغال القاعة.';

  @override
  String get onboardingMonitoringTitle => 'مراقبة مباشرة';

  @override
  String get onboardingMonitoringDesc =>
      'راقب حالة القاعة والأجهزة لحظة بلحظة.';

  @override
  String get appName => 'قاعة المحاضرات الذكية';

  @override
  String get welcomeBack => 'أهلاً بعودتك!';

  @override
  String get signInSubtitle => 'سجّل الدخول لإدارة قاعة المحاضرات الذكية.';

  @override
  String get emailAddress => 'البريد الإلكتروني';

  @override
  String get emailHint => 'instructor@university.edu';

  @override
  String get password => 'كلمة المرور';

  @override
  String get show => 'إظهار';

  @override
  String get hide => 'إخفاء';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get emailEmpty => 'البريد الإلكتروني لا يمكن أن يكون فارغاً';

  @override
  String get emailMissingAt => 'يجب أن يحتوي البريد الإلكتروني على @';

  @override
  String get emailMustEndWithCom => 'يجب أن ينتهي البريد الإلكتروني بـ .com';

  @override
  String get passwordEmpty => 'كلمة المرور لا يمكن أن تكون فارغة';

  @override
  String passwordTooShort(int min) {
    return 'يجب أن تكون كلمة المرور $min أحرف على الأقل';
  }

  @override
  String get navOverview => 'نظرة عامة';

  @override
  String get navDevices => 'الأجهزة';

  @override
  String get navSchedule => 'الجدول';

  @override
  String get navActivity => 'النشاط';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get roomSystemsRunning => 'أنظمة القاعة تعمل بسلاسة.';

  @override
  String get automationHint =>
      'تقوم قراءات الإشغال والحساسات بتشغيل الأجهزة المحددة تلقائياً.';

  @override
  String get simulated => 'محاكاة';

  @override
  String get fixedMode => 'الوضع الثابت';

  @override
  String get dynamicMode => 'الوضع الديناميكي';

  @override
  String get roomClimate => 'مناخ القاعة';

  @override
  String get updatedNow => 'تم التحديث الآن';

  @override
  String get temperature => 'درجة الحرارة';

  @override
  String get humidity => 'الرطوبة';

  @override
  String get occupancy => 'الإشغال';

  @override
  String get quickControls => 'التحكم السريع';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get fixedModeTitle => 'الوضع الثابت';

  @override
  String get dynamicModeTitle => 'الوضع الديناميكي';

  @override
  String get fixedModeSubtitle => 'إعداداتك. تحكمك.';

  @override
  String get dynamicModeSubtitle => 'قاعة أذكى، بشكل تلقائي.';

  @override
  String get fixedModeHint =>
      'تبقى الأجهزة على الإعدادات التي اخترتها حتى تغيّرها.';

  @override
  String get manualControls => 'التحكم اليدوي';

  @override
  String get automationRules => 'قواعد الأتمتة';

  @override
  String activeCount(int count) {
    return '$count مفعّلة';
  }

  @override
  String get brightness => 'السطوع';

  @override
  String get fixedModeNote => 'الوضع التلقائي مفعّل. القراءات تتحدث مباشرة.';

  @override
  String get dynamicModeNote =>
      'الوضع اليدوي مفعّل. التغييرات تُطبّق على القاعة فوراً.';

  @override
  String get lectureHall => 'القاعة';

  @override
  String get todaysLectures => 'محاضرات اليوم';

  @override
  String get lectures => 'المحاضرات';

  @override
  String lecturesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محاضرة',
      many: '$count محاضرة',
      few: '$count محاضرات',
      two: 'محاضرتان',
      one: 'محاضرة واحدة',
      zero: 'لا محاضرات',
    );
    return '$_temp0';
  }

  @override
  String studentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طالب',
      many: '$count طالباً',
      few: '$count طلاب',
      two: 'طالبان',
      one: 'طالب واحد',
      zero: 'لا طلاب',
    );
    return '$_temp0';
  }

  @override
  String get statusCompleted => 'مكتملة';

  @override
  String get statusInProgress => 'جارية';

  @override
  String get statusUpcoming => 'قادمة';

  @override
  String get statusNew => 'جديدة';

  @override
  String get addLecture => 'إضافة محاضرة';

  @override
  String get lectureAddedTitle => 'تمت إضافة المحاضرة إلى الجدول';

  @override
  String lectureSavedFor(String title, String time) {
    return 'تم حفظ $title الساعة $time.';
  }

  @override
  String get noLecturesForDay => 'لا توجد محاضرات في هذا اليوم.';

  @override
  String get controls => 'التحكم';

  @override
  String get mainLights => 'الإضاءة الرئيسية';

  @override
  String get ventilation => 'التهوية';

  @override
  String levelLabel(int level) {
    return 'المستوى $level';
  }

  @override
  String levelsCount(int count) {
    return '$count مستويات';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noHalls => 'لا توجد قاعات متاحة';

  @override
  String get scheduleNetworkError => 'تحقق من اتصال الإنترنت وحاول مرة أخرى.';

  @override
  String get scheduleGenericError => 'حدث خطأ أثناء تحميل الجدول.';

  @override
  String get off => 'مغلق';

  @override
  String get overviewLoadError => 'تعذّر تحميل بيانات القاعة.';

  @override
  String get controlWriteError => 'تعذّر إرسال الأمر. حاول مرة أخرى.';

  @override
  String get settingsGeneral => 'عام';

  @override
  String get profileRoleInstructor => 'مدرّس';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationsSubtitle => 'تنبيهات القاعة وتذكيرات المحاضرات';

  @override
  String get darkAppearance => 'المظهر الداكن';

  @override
  String get language => 'اللغة';

  @override
  String get chooseLanguage => 'اختر اللغة';

  @override
  String get languageSystem => 'لغة الجهاز';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get logOutConfirmation => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get support => 'الدعم';

  @override
  String get reportAProblem => 'الإبلاغ عن مشكلة';

  @override
  String get reportProblemDescription =>
      'أخبر فريق الدعم بما حدث وأين لاحظت المشكلة.';

  @override
  String get today => 'اليوم';

  @override
  String get markAllRead => 'تعليم الكل كمقروء';

  @override
  String get allCaughtUp => 'تمت قراءة الكل';

  @override
  String get allNotificationsRead => 'تمت قراءة كل الإشعارات';

  @override
  String get recentAlertsAvailable =>
      'التنبيهات الحديثة ما زالت متاحة بالأسفل.';

  @override
  String get categoryAll => 'كل الأجهزة';

  @override
  String get categoryLighting => 'الإضاءة';

  @override
  String get categoryClimate => 'المناخ';

  @override
  String get roomDevices => 'أجهزة القاعة';

  @override
  String devicesSummary(int total, int powered) {
    return '$total أجهزة · $powered تعمل';
  }

  @override
  String get controlsLockedHint => 'عناصر التحكم مقفلة أثناء المحاضرة الجارية.';

  @override
  String get reportProblem => 'الإبلاغ عن مشكلة';

  @override
  String get reportProblemSubtitle =>
      'أخبر فريق الدعم بما حدث وأين لاحظت المشكلة.';

  @override
  String get reportLabel => 'صف المشكلة';

  @override
  String get reportHint => 'ماذا حدث؟ اذكر القاعة والوقت إن أمكن.';

  @override
  String get sendReport => 'إرسال البلاغ';

  @override
  String get reportSent => 'تم إرسال البلاغ. شكراً لك.';

  @override
  String get reportEmptyError => 'من فضلك اكتب وصف المشكلة أولاً.';

  @override
  String get reportNetworkError => 'تحقق من اتصال الإنترنت وحاول مرة أخرى.';

  @override
  String get reportAuthError => 'من فضلك سجّل الدخول مرة أخرى لإرسال البلاغ.';

  @override
  String get reportGenericError => 'تعذّر إرسال البلاغ. حاول مرة أخرى.';
}
