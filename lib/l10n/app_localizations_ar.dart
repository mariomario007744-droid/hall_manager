// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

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
}
