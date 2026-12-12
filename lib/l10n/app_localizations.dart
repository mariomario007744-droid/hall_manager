import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @splashTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Lecture Hall'**
  String get splashTitle;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Smarter Spaces, Better Learning.'**
  String get splashTagline;

  /// No description provided for @splashFooter.
  ///
  /// In en, this message translates to:
  /// **'A smarter hall starts here.'**
  String get splashFooter;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @smarterSpaces.
  ///
  /// In en, this message translates to:
  /// **'SMARTER SPACES'**
  String get smarterSpaces;

  /// No description provided for @onboardingControlTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Control'**
  String get onboardingControlTitle;

  /// No description provided for @onboardingControlDesc.
  ///
  /// In en, this message translates to:
  /// **'Control all lecture hall devices from one place.'**
  String get onboardingControlDesc;

  /// No description provided for @onboardingAutomationTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Automation'**
  String get onboardingAutomationTitle;

  /// No description provided for @onboardingAutomationDesc.
  ///
  /// In en, this message translates to:
  /// **'Automate lighting and ventilation based on room occupancy.'**
  String get onboardingAutomationDesc;

  /// No description provided for @onboardingMonitoringTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Monitoring'**
  String get onboardingMonitoringTitle;

  /// No description provided for @onboardingMonitoringDesc.
  ///
  /// In en, this message translates to:
  /// **'Monitor room conditions and device status in real time.'**
  String get onboardingMonitoringDesc;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'SMART LECTURE HALL'**
  String get appName;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get welcomeBack;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your smart lecture hall.'**
  String get signInSubtitle;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'instructor@university.edu'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @emailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Email cannot be empty'**
  String get emailEmpty;

  /// No description provided for @emailMissingAt.
  ///
  /// In en, this message translates to:
  /// **'Email must contain @'**
  String get emailMissingAt;

  /// No description provided for @emailMustEndWithCom.
  ///
  /// In en, this message translates to:
  /// **'Email must end with .com'**
  String get emailMustEndWithCom;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Password cannot be empty'**
  String get passwordEmpty;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least {min} characters long'**
  String passwordTooShort(int min);

  /// No description provided for @navOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navOverview;

  /// No description provided for @navDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get navDevices;

  /// No description provided for @navSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get navSchedule;

  /// No description provided for @navActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get navActivity;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @roomSystemsRunning.
  ///
  /// In en, this message translates to:
  /// **'Room systems are running smoothly.'**
  String get roomSystemsRunning;

  /// No description provided for @automationHint.
  ///
  /// In en, this message translates to:
  /// **'Occupancy and sensor thresholds automate selected devices.'**
  String get automationHint;

  /// No description provided for @simulated.
  ///
  /// In en, this message translates to:
  /// **'SIMULATED'**
  String get simulated;

  /// No description provided for @fixedMode.
  ///
  /// In en, this message translates to:
  /// **'Fixed mode'**
  String get fixedMode;

  /// No description provided for @dynamicMode.
  ///
  /// In en, this message translates to:
  /// **'Dynamic mode'**
  String get dynamicMode;

  /// No description provided for @roomClimate.
  ///
  /// In en, this message translates to:
  /// **'Room climate'**
  String get roomClimate;

  /// No description provided for @updatedNow.
  ///
  /// In en, this message translates to:
  /// **'Updated now'**
  String get updatedNow;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @humidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidity;

  /// No description provided for @occupancy.
  ///
  /// In en, this message translates to:
  /// **'Occupancy'**
  String get occupancy;

  /// No description provided for @quickControls.
  ///
  /// In en, this message translates to:
  /// **'Quick controls'**
  String get quickControls;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @fixedModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Fixed Mode'**
  String get fixedModeTitle;

  /// No description provided for @dynamicModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Mode'**
  String get dynamicModeTitle;

  /// No description provided for @fixedModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your settings. Your control.'**
  String get fixedModeSubtitle;

  /// No description provided for @dynamicModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A smarter room, automatically.'**
  String get dynamicModeSubtitle;

  /// No description provided for @fixedModeHint.
  ///
  /// In en, this message translates to:
  /// **'Devices stay at your chosen settings until you change them.'**
  String get fixedModeHint;

  /// No description provided for @manualControls.
  ///
  /// In en, this message translates to:
  /// **'Manual controls'**
  String get manualControls;

  /// No description provided for @automationRules.
  ///
  /// In en, this message translates to:
  /// **'Automation rules'**
  String get automationRules;

  /// No description provided for @activeCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String activeCount(int count);

  /// No description provided for @brightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get brightness;

  /// No description provided for @fixedModeNote.
  ///
  /// In en, this message translates to:
  /// **'Automatic mode is on. Readings update live.'**
  String get fixedModeNote;

  /// No description provided for @dynamicModeNote.
  ///
  /// In en, this message translates to:
  /// **'Manual mode is on. Changes apply to the room immediately.'**
  String get dynamicModeNote;

  /// No description provided for @lectureHall.
  ///
  /// In en, this message translates to:
  /// **'Lecture hall'**
  String get lectureHall;

  /// No description provided for @todaysLectures.
  ///
  /// In en, this message translates to:
  /// **'Today\'s lectures'**
  String get todaysLectures;

  /// No description provided for @lectures.
  ///
  /// In en, this message translates to:
  /// **'Lectures'**
  String get lectures;

  /// No description provided for @lecturesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lecture} other{{count} lectures}}'**
  String lecturesCount(int count);

  /// No description provided for @studentsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 student} other{{count} students}}'**
  String studentsCount(int count);

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusInProgress;

  /// No description provided for @statusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get statusUpcoming;

  /// No description provided for @statusNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get statusNew;

  /// No description provided for @addLecture.
  ///
  /// In en, this message translates to:
  /// **'Add lecture'**
  String get addLecture;

  /// No description provided for @lectureAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'Lecture added to the schedule'**
  String get lectureAddedTitle;

  /// No description provided for @lectureSavedFor.
  ///
  /// In en, this message translates to:
  /// **'{title} is saved for {time}.'**
  String lectureSavedFor(String title, String time);

  /// No description provided for @noLecturesForDay.
  ///
  /// In en, this message translates to:
  /// **'No lectures scheduled for this day.'**
  String get noLecturesForDay;

  /// No description provided for @controls.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get controls;

  /// No description provided for @mainLights.
  ///
  /// In en, this message translates to:
  /// **'Main lights'**
  String get mainLights;

  /// No description provided for @ventilation.
  ///
  /// In en, this message translates to:
  /// **'Ventilation'**
  String get ventilation;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelLabel(int level);

  /// No description provided for @levelsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} levels'**
  String levelsCount(int count);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noHalls.
  ///
  /// In en, this message translates to:
  /// **'No halls available'**
  String get noHalls;

  /// No description provided for @scheduleNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get scheduleNetworkError;

  /// No description provided for @scheduleGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while loading the schedule.'**
  String get scheduleGenericError;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @overviewLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load room data.'**
  String get overviewLoadError;

  /// No description provided for @controlWriteError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the command. Try again.'**
  String get controlWriteError;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @profileRoleInstructor.
  ///
  /// In en, this message translates to:
  /// **'Instructor'**
  String get profileRoleInstructor;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Room alerts and lecture reminders'**
  String get notificationsSubtitle;

  /// No description provided for @darkAppearance.
  ///
  /// In en, this message translates to:
  /// **'Dark appearance'**
  String get darkAppearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get languageSystem;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logOutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logOutConfirmation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @reportAProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportAProblem;

  /// No description provided for @reportProblemDescription.
  ///
  /// In en, this message translates to:
  /// **'Tell support what happened and where you saw the issue.'**
  String get reportProblemDescription;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllRead;

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get allCaughtUp;

  /// No description provided for @allNotificationsRead.
  ///
  /// In en, this message translates to:
  /// **'All notifications read'**
  String get allNotificationsRead;

  /// No description provided for @recentAlertsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Recent alerts are still available below.'**
  String get recentAlertsAvailable;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All devices'**
  String get categoryAll;

  /// No description provided for @categoryLighting.
  ///
  /// In en, this message translates to:
  /// **'Lighting'**
  String get categoryLighting;

  /// No description provided for @categoryClimate.
  ///
  /// In en, this message translates to:
  /// **'Climate'**
  String get categoryClimate;

  /// No description provided for @roomDevices.
  ///
  /// In en, this message translates to:
  /// **'Room devices'**
  String get roomDevices;

  /// No description provided for @devicesSummary.
  ///
  /// In en, this message translates to:
  /// **'{total} devices · {powered} powered on'**
  String devicesSummary(int total, int powered);

  /// No description provided for @controlsLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Controls are locked during an active lecture.'**
  String get controlsLockedHint;

  /// No description provided for @reportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportProblem;

  /// No description provided for @reportProblemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell the support team what happened and where.'**
  String get reportProblemSubtitle;

  /// No description provided for @reportLabel.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem'**
  String get reportLabel;

  /// No description provided for @reportHint.
  ///
  /// In en, this message translates to:
  /// **'What happened? Include the hall and the time if you can.'**
  String get reportHint;

  /// No description provided for @sendReport.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get sendReport;

  /// No description provided for @reportSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent. Thank you.'**
  String get reportSent;

  /// No description provided for @reportEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Please describe the problem first.'**
  String get reportEmptyError;

  /// No description provided for @reportNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get reportNetworkError;

  /// No description provided for @reportAuthError.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again to send a report.'**
  String get reportAuthError;

  /// No description provided for @reportGenericError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the report. Try again.'**
  String get reportGenericError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
