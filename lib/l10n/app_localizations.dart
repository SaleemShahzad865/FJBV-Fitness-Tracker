import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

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
/// Please make sure the following is an up-to-date list of all locales used by
/// this package:
///
/// ```yaml
/// dependencies:
///   flutter:
///     sdk: flutter
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
/// flutter:
///   generate: true
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by this app, you’ll need to edit this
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations this delegate can be loaded from.
  ///
  /// Returns a list of locales this delegate can be loaded from consisting of
  /// - `en` (English)
  /// - `es` (Spanish)
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// App title
  String get appTitle;

  /// Navigation labels
  String get connectionTab;
  String get parametersTab;
  String get setThresholdsTab;
  String get viewThresholdsTab;
  String get graphsTab;

  /// Connection page
  String get sportsTrackerTitle;
  String get realTimeMonitoring;
  String get deviceConnected;
  String get deviceDisconnected;
  String get selectActivityMode;
  String get chooseSportTracking;
  String get connectDeviceFirst;
  String get monitorPerformance;

  /// Status indicators
  String get mqttLabel;
  String get esp32Label;
  String get batteryLabel;

  /// Sport modes
  String get soccerMode;
  String get pedalTennisMode;
  String get walkingMode;
  String get runningMode;
  String get basketballMode;

  /// Parameters page
  String get liveTrackingActive;
  String get generalActivity;
  String get performanceMetrics;
  String get quickActions;
  String get refreshData;
  String get viewAnalytics;

  /// Metric labels
  String get steps;
  String get distance;
  String get maxSpeed;
  String get jumps;
  String get jumpHeight;
  String get sprints;
  String get ballHits;
  String get directionChanges;
  String get totalTurns;

  /// Thresholds page
  String get setThresholds;
  String get selectMode;
  String get selectThresholdType;
  String get enterNewValue;
  String get sendThresholdUpdate;
  String get currentThresholds;

  /// Graph page
  String get performanceAnalytics;
  String get trackAthleticPerformance;
  String get timePeriod;
  String get selectDate;

  /// Chart sections
  String get movementActivity;
  String get athleticPerformance;
  String get gameAnalytics;

  /// Chart titles
  String get stepsOverTime;
  String get distanceCovered;
  String get speedProfile;
  String get jumpActivity;
  String get sprintSessions;
  String get ballContacts;
  String get turningActivity;

  /// Units
  String get meters;
  String get metersPerSecond;
  String get stepsUnit;
  String get metersUnit;
  String get speedUnit;
  String get jumpsUnit;
  String get contactsUnit;
  String get changesUnit;
  String get turnsUnit;

  /// Status messages
  String get thresholdUpdateSent;
  String get notConnectedToBroker;
  String get modeActivated;
  String get dataParsingError;
  String get failedToConnect;
  String get connectionError;

  /// Language switcher
  String get language;
  String get english;
  String get spanish;

  /// Language selection screen
  String get chooseYourLanguage;
  String get chooseYourLanguageSubtitle;

  /// Bottom navigation
  String get connection;
  String get parameters;
  String get graphs;

  /// Additional UI strings
  String get totalJumps;
  String get avgHeight;
  String get sprintCount;
  String get codEvents;
  String get ballContactsChart;
  String get noDataAvailable;
  String get day;
  String get month;
  String get year;

  /// New UI strings
  String get fitnessTrackerTitle;
  String get chooseLanguageToGetStarted;
  String get realTimeFitnessMonitoring;
  String get realTimeFitnessMonitoringShort;
  String get chooseActivityMode;
  String get selectSportToTrack;
  String get refresh;
  String get active;
  String get direction;
  String get change;
  String get noThresholdsDataReceived;
  String get filterOptions;
  String get tryingToConnect;
  String get refreshingData;
  String get liveDataReceived;
  String get sportModeActivated;
  String get cannotChangeMode;
  String get cannotPing;
  String get thresholdUpdateSentDemo;
  String get statusUpdate;
  String get connected;
  String get disconnected;
  String get demoMode;
  String get connectionFailed;
  String get connecting;
  String get unknown;
  String get demo;
  String get connectToMqttBroker;
  String get pingEsp32Device;
  String get changeLanguage;

  String get welcomeToFJBV;
  String get connectToTracker;

  // Additional notification messages
  String get batteryLevel;
  String get pleaseSelectModeTypeValue;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
