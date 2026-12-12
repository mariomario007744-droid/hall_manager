// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get splashTitle => 'Smart Lecture Hall';

  @override
  String get splashTagline => 'Smarter Spaces, Better Learning.';

  @override
  String get splashFooter => 'A smarter hall starts here.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get smarterSpaces => 'SMARTER SPACES';

  @override
  String get onboardingControlTitle => 'Smart Control';

  @override
  String get onboardingControlDesc =>
      'Control all lecture hall devices from one place.';

  @override
  String get onboardingAutomationTitle => 'Smart Automation';

  @override
  String get onboardingAutomationDesc =>
      'Automate lighting and ventilation based on room occupancy.';

  @override
  String get onboardingMonitoringTitle => 'Live Monitoring';

  @override
  String get onboardingMonitoringDesc =>
      'Monitor room conditions and device status in real time.';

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

  @override
  String get goodMorning => 'Good morning';

  @override
  String get roomSystemsRunning => 'Room systems are running smoothly.';

  @override
  String get automationHint =>
      'Occupancy and sensor thresholds automate selected devices.';

  @override
  String get simulated => 'SIMULATED';

  @override
  String get fixedMode => 'Fixed mode';

  @override
  String get dynamicMode => 'Dynamic mode';

  @override
  String get roomClimate => 'Room climate';

  @override
  String get updatedNow => 'Updated now';

  @override
  String get temperature => 'Temperature';

  @override
  String get humidity => 'Humidity';

  @override
  String get occupancy => 'Occupancy';

  @override
  String get quickControls => 'Quick controls';

  @override
  String get viewAll => 'View all';

  @override
  String get fixedModeTitle => 'Fixed Mode';

  @override
  String get dynamicModeTitle => 'Dynamic Mode';

  @override
  String get fixedModeSubtitle => 'Your settings. Your control.';

  @override
  String get dynamicModeSubtitle => 'A smarter room, automatically.';

  @override
  String get fixedModeHint =>
      'Devices stay at your chosen settings until you change them.';

  @override
  String get manualControls => 'Manual controls';

  @override
  String get automationRules => 'Automation rules';

  @override
  String activeCount(int count) {
    return '$count active';
  }

  @override
  String get brightness => 'Brightness';

  @override
  String get fixedModeNote => 'Automatic mode is on. Readings update live.';

  @override
  String get dynamicModeNote =>
      'Manual mode is on. Changes apply to the room immediately.';

  @override
  String get lectureHall => 'Lecture hall';

  @override
  String get todaysLectures => 'Today\'s lectures';

  @override
  String get lectures => 'Lectures';

  @override
  String lecturesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lectures',
      one: '1 lecture',
    );
    return '$_temp0';
  }

  @override
  String studentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count students',
      one: '1 student',
    );
    return '$_temp0';
  }

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusUpcoming => 'Upcoming';

  @override
  String get statusNew => 'New';

  @override
  String get addLecture => 'Add lecture';

  @override
  String get lectureAddedTitle => 'Lecture added to the schedule';

  @override
  String lectureSavedFor(String title, String time) {
    return '$title is saved for $time.';
  }

  @override
  String get noLecturesForDay => 'No lectures scheduled for this day.';

  @override
  String get controls => 'Controls';

  @override
  String get mainLights => 'Main lights';

  @override
  String get ventilation => 'Ventilation';

  @override
  String levelLabel(int level) {
    return 'Level $level';
  }

  @override
  String levelsCount(int count) {
    return '$count levels';
  }

  @override
  String get retry => 'Retry';

  @override
  String get noHalls => 'No halls available';

  @override
  String get scheduleNetworkError =>
      'Check your internet connection and try again.';

  @override
  String get scheduleGenericError =>
      'Something went wrong while loading the schedule.';

  @override
  String get off => 'Off';

  @override
  String get overviewLoadError => 'Couldn\'t load room data.';

  @override
  String get controlWriteError => 'Couldn\'t send the command. Try again.';

  @override
  String get settingsGeneral => 'General';

  @override
  String get profileRoleInstructor => 'Instructor';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle => 'Room alerts and lecture reminders';

  @override
  String get darkAppearance => 'Dark appearance';

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get languageSystem => 'Device language';

  @override
  String get logOut => 'Log out';

  @override
  String get logOutConfirmation => 'Are you sure you want to log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get support => 'Support';

  @override
  String get reportAProblem => 'Report a problem';

  @override
  String get reportProblemDescription =>
      'Tell support what happened and where you saw the issue.';

  @override
  String get today => 'Today';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get allCaughtUp => 'All caught up';

  @override
  String get allNotificationsRead => 'All notifications read';

  @override
  String get recentAlertsAvailable =>
      'Recent alerts are still available below.';

  @override
  String get categoryAll => 'All devices';

  @override
  String get categoryLighting => 'Lighting';

  @override
  String get categoryClimate => 'Climate';

  @override
  String get roomDevices => 'Room devices';

  @override
  String devicesSummary(int total, int powered) {
    return '$total devices · $powered powered on';
  }

  @override
  String get controlsLockedHint =>
      'Controls are locked during an active lecture.';

  @override
  String get reportProblem => 'Report a problem';

  @override
  String get reportProblemSubtitle =>
      'Tell the support team what happened and where.';

  @override
  String get reportLabel => 'Describe the problem';

  @override
  String get reportHint =>
      'What happened? Include the hall and the time if you can.';

  @override
  String get sendReport => 'Send report';

  @override
  String get reportSent => 'Report sent. Thank you.';

  @override
  String get reportEmptyError => 'Please describe the problem first.';

  @override
  String get reportNetworkError =>
      'Check your internet connection and try again.';

  @override
  String get reportAuthError => 'Please sign in again to send a report.';

  @override
  String get reportGenericError => 'Couldn\'t send the report. Try again.';
}
