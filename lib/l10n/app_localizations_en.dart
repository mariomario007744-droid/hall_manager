// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'SMART LECTURE HALL';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get signInSubtitle => 'Sign in to manage your smart lecture hall.';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get emailHint => 'instructor@university.edu';

  @override
  String get password => 'Password';

  @override
  String get show => 'Show';

  @override
  String get hide => 'Hide';

  @override
  String get login => 'Login';

  @override
  String get emailEmpty => 'Email cannot be empty';

  @override
  String get emailMissingAt => 'Email must contain @';

  @override
  String get emailMustEndWithCom => 'Email must end with .com';

  @override
  String get passwordEmpty => 'Password cannot be empty';

  @override
  String passwordTooShort(int min) {
    return 'Password must be at least $min characters long';
  }

  @override
  String get navOverview => 'Overview';

  @override
  String get navDevices => 'Devices';

  @override
  String get navSchedule => 'Schedule';

  @override
  String get navActivity => 'Activity';

  @override
  String get navSettings => 'Settings';
}
