import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_pt.dart';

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
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'{appName}'**
  String appTitle(String appName);

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navLogbook.
  ///
  /// In en, this message translates to:
  /// **'Logbook'**
  String get navLogbook;

  /// No description provided for @navCoach.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get navCoach;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get commonSkip;

  /// No description provided for @commonStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get commonStop;

  /// No description provided for @commonNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get commonNotSet;

  /// No description provided for @commonNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get commonNotRecorded;

  /// No description provided for @commonNotSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get commonNotSpecified;

  /// No description provided for @commonNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get commonNone;

  /// No description provided for @commonActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get commonActive;

  /// No description provided for @commonSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get commonSkills;

  /// No description provided for @commonSupervisor.
  ///
  /// In en, this message translates to:
  /// **'Supervisor'**
  String get commonSupervisor;

  /// No description provided for @weatherClear.
  ///
  /// In en, this message translates to:
  /// **'Clear / Dry'**
  String get weatherClear;

  /// No description provided for @weatherRainLight.
  ///
  /// In en, this message translates to:
  /// **'Light Rain / Wet Roads'**
  String get weatherRainLight;

  /// No description provided for @weatherRainHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy Rain / Downpour'**
  String get weatherRainHeavy;

  /// No description provided for @weatherSnowIce.
  ///
  /// In en, this message translates to:
  /// **'Snow / Ice / Slush'**
  String get weatherSnowIce;

  /// No description provided for @weatherFog.
  ///
  /// In en, this message translates to:
  /// **'Fog / Low Visibility'**
  String get weatherFog;

  /// No description provided for @weatherWind.
  ///
  /// In en, this message translates to:
  /// **'High Wind'**
  String get weatherWind;

  /// No description provided for @roadParkingLot.
  ///
  /// In en, this message translates to:
  /// **'Parking Lot'**
  String get roadParkingLot;

  /// No description provided for @roadResidential.
  ///
  /// In en, this message translates to:
  /// **'Residential'**
  String get roadResidential;

  /// No description provided for @roadUrban.
  ///
  /// In en, this message translates to:
  /// **'Urban / Multi-Lane'**
  String get roadUrban;

  /// No description provided for @roadRural.
  ///
  /// In en, this message translates to:
  /// **'Rural / Country'**
  String get roadRural;

  /// No description provided for @roadHighway.
  ///
  /// In en, this message translates to:
  /// **'Highway / Expressway'**
  String get roadHighway;

  /// No description provided for @vehicleSedan.
  ///
  /// In en, this message translates to:
  /// **'Sedan'**
  String get vehicleSedan;

  /// No description provided for @vehicleHatchback.
  ///
  /// In en, this message translates to:
  /// **'Hatchback'**
  String get vehicleHatchback;

  /// No description provided for @vehicleSuv.
  ///
  /// In en, this message translates to:
  /// **'SUV'**
  String get vehicleSuv;

  /// No description provided for @vehiclePickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get vehiclePickup;

  /// No description provided for @vehicleWagon.
  ///
  /// In en, this message translates to:
  /// **'Wagon'**
  String get vehicleWagon;

  /// No description provided for @vehicleCoupe.
  ///
  /// In en, this message translates to:
  /// **'Coupe'**
  String get vehicleCoupe;

  /// No description provided for @vehicleMinivan.
  ///
  /// In en, this message translates to:
  /// **'Minivan'**
  String get vehicleMinivan;

  /// No description provided for @ratingNeedsHelp.
  ///
  /// In en, this message translates to:
  /// **'Needs Help'**
  String get ratingNeedsHelp;

  /// No description provided for @ratingProficient.
  ///
  /// In en, this message translates to:
  /// **'Proficient'**
  String get ratingProficient;

  /// No description provided for @ratingIndependent.
  ///
  /// In en, this message translates to:
  /// **'Independent'**
  String get ratingIndependent;

  /// No description provided for @ratingIndependentMastered.
  ///
  /// In en, this message translates to:
  /// **'Independent / Mastered'**
  String get ratingIndependentMastered;

  /// No description provided for @ratingNotGraded.
  ///
  /// In en, this message translates to:
  /// **'Not Graded'**
  String get ratingNotGraded;

  /// No description provided for @onboardingTagline.
  ///
  /// In en, this message translates to:
  /// **'100% Offline  •  Zero GPS  •  Zero Accounts'**
  String get onboardingTagline;

  /// No description provided for @onboardingStep1.
  ///
  /// In en, this message translates to:
  /// **'1. Profile & State'**
  String get onboardingStep1;

  /// No description provided for @onboardingStep2.
  ///
  /// In en, this message translates to:
  /// **'2. How It Works'**
  String get onboardingStep2;

  /// No description provided for @onboardingLearnerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Learner\'s Name'**
  String get onboardingLearnerNameLabel;

  /// No description provided for @onboardingLearnerNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Alex'**
  String get onboardingLearnerNameHint;

  /// No description provided for @onboardingLearnerNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter learner name'**
  String get onboardingLearnerNameError;

  /// No description provided for @onboardingSupervisorNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Name (Supervising Driver)'**
  String get onboardingSupervisorNameLabel;

  /// No description provided for @onboardingSupervisorNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Mom, Dad, or Full Name'**
  String get onboardingSupervisorNameHint;

  /// No description provided for @onboardingSupervisorNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter supervisor name'**
  String get onboardingSupervisorNameError;

  /// No description provided for @onboardingStateRulesLabel.
  ///
  /// In en, this message translates to:
  /// **'State Licensing Rules'**
  String get onboardingStateRulesLabel;

  /// No description provided for @onboardingStateRequirementsHeader.
  ///
  /// In en, this message translates to:
  /// **'{stateName} REQUIREMENTS'**
  String onboardingStateRequirementsHeader(String stateName);

  /// No description provided for @onboardingTotalHours.
  ///
  /// In en, this message translates to:
  /// **'Total: {value}'**
  String onboardingTotalHours(String value);

  /// No description provided for @onboardingNightHours.
  ///
  /// In en, this message translates to:
  /// **'Night: {value}'**
  String onboardingNightHours(String value);

  /// No description provided for @onboardingHoursCount.
  ///
  /// In en, this message translates to:
  /// **'{hours} hrs'**
  String onboardingHoursCount(int hours);

  /// No description provided for @onboardingNoMin.
  ///
  /// In en, this message translates to:
  /// **'No min'**
  String get onboardingNoMin;

  /// No description provided for @onboardingRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get onboardingRecommended;

  /// No description provided for @onboardingPermitDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Permit Issue Date (Optional)'**
  String get onboardingPermitDateLabel;

  /// No description provided for @onboardingPermitDateHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to track 6-month holding period'**
  String get onboardingPermitDateHint;

  /// No description provided for @onboardingNextButton.
  ///
  /// In en, this message translates to:
  /// **'Next: How It Works'**
  String get onboardingNextButton;

  /// No description provided for @onboardingGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'How {appName} Works'**
  String onboardingGuideTitle(String appName);

  /// No description provided for @onboardingGuideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A quick overview before your first supervised drive.'**
  String get onboardingGuideSubtitle;

  /// No description provided for @onboardingCardHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Supervised Hours'**
  String get onboardingCardHoursTitle;

  /// No description provided for @onboardingCardHoursBody.
  ///
  /// In en, this message translates to:
  /// **'Time your learner\'s drives privately offline and export a printable driving log when ready for their road test.'**
  String get onboardingCardHoursBody;

  /// No description provided for @onboardingCardCurriculumTitle.
  ///
  /// In en, this message translates to:
  /// **'Phases, Lessons & Tasks'**
  String get onboardingCardCurriculumTitle;

  /// No description provided for @onboardingCardCurriculumBody.
  ///
  /// In en, this message translates to:
  /// **'Progress at your learner\'s pace through 6 structured Phases broken into focused Lessons and bite-sized Tasks you can rate on the go.'**
  String get onboardingCardCurriculumBody;

  /// No description provided for @onboardingCardCuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Supervisor Cues'**
  String get onboardingCardCuesTitle;

  /// No description provided for @onboardingCardCuesBody.
  ///
  /// In en, this message translates to:
  /// **'Short passenger-seat coaching prompts remind you what to focus on during a drive—keep feedback calm and debrief once parked.'**
  String get onboardingCardCuesBody;

  /// No description provided for @onboardingTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Highway Progress Tracker'**
  String get onboardingTrackerTitle;

  /// No description provided for @onboardingTrackerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the vehicle silhouette & paint color that drives toward the Road Test sign as you log hours.'**
  String get onboardingTrackerSubtitle;

  /// No description provided for @onboardingVehicleStyle.
  ///
  /// In en, this message translates to:
  /// **'VEHICLE STYLE'**
  String get onboardingVehicleStyle;

  /// No description provided for @onboardingPaintColor.
  ///
  /// In en, this message translates to:
  /// **'PAINT COLOR'**
  String get onboardingPaintColor;

  /// No description provided for @onboardingDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'{appName} is a practice log and coaching companion by {publisher}—not a primary teaching aid or replacement for professional driving instruction, and not affiliated with any state RMV/DMV. Always verify current licensing requirements with your state.'**
  String onboardingDisclaimer(String appName, String publisher);

  /// No description provided for @onboardingLetsDrive.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Drive'**
  String get onboardingLetsDrive;

  /// No description provided for @homeStartDrive.
  ///
  /// In en, this message translates to:
  /// **'START DRIVE'**
  String get homeStartDrive;

  /// No description provided for @homeResumeDrive.
  ///
  /// In en, this message translates to:
  /// **'RESUME DRIVE'**
  String get homeResumeDrive;

  /// No description provided for @homeLogPast.
  ///
  /// In en, this message translates to:
  /// **'Add Drive'**
  String get homeLogPast;

  /// No description provided for @homeRecentDrives.
  ///
  /// In en, this message translates to:
  /// **'RECENT DRIVES'**
  String get homeRecentDrives;

  /// No description provided for @homeOpenLogbook.
  ///
  /// In en, this message translates to:
  /// **'Open Logbook'**
  String get homeOpenLogbook;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'View All ({count})'**
  String homeViewAll(int count);

  /// No description provided for @homeDrivePaused.
  ///
  /// In en, this message translates to:
  /// **'DRIVE PAUSED'**
  String get homeDrivePaused;

  /// No description provided for @homeActiveDriveRunning.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE DRIVE RUNNING'**
  String get homeActiveDriveRunning;

  /// No description provided for @homeElapsedTapToOpen.
  ///
  /// In en, this message translates to:
  /// **'{time} elapsed — tap to open cockpit'**
  String homeElapsedTapToOpen(String time);

  /// No description provided for @homeSupervisedHours.
  ///
  /// In en, this message translates to:
  /// **'SUPERVISED HOURS'**
  String get homeSupervisedHours;

  /// No description provided for @homeOfTotalHrs.
  ///
  /// In en, this message translates to:
  /// **'/ {hours} hrs'**
  String homeOfTotalHrs(int hours);

  /// No description provided for @homeHrsLogged.
  ///
  /// In en, this message translates to:
  /// **'hrs logged'**
  String get homeHrsLogged;

  /// No description provided for @homeNightLabel.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get homeNightLabel;

  /// No description provided for @homeSkillsCount.
  ///
  /// In en, this message translates to:
  /// **'Skills ({earned}/6)'**
  String homeSkillsCount(int earned);

  /// No description provided for @homeTestEligible.
  ///
  /// In en, this message translates to:
  /// **'Test eligible {date}'**
  String homeTestEligible(String date);

  /// No description provided for @homePermitHoldComplete.
  ///
  /// In en, this message translates to:
  /// **'Permit hold complete'**
  String get homePermitHoldComplete;

  /// No description provided for @homeHrsPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{rate} hrs/wk'**
  String homeHrsPerWeek(String rate);

  /// No description provided for @homeEstDate.
  ///
  /// In en, this message translates to:
  /// **' · est. {date}'**
  String homeEstDate(String date);

  /// No description provided for @homePracticeTodayPhase.
  ///
  /// In en, this message translates to:
  /// **'PRACTICE TODAY • PHASE {number}'**
  String homePracticeTodayPhase(int number);

  /// No description provided for @homeLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Lesson {number}: {title}'**
  String homeLessonTitle(String number, String title);

  /// No description provided for @homeFocusPrefix.
  ///
  /// In en, this message translates to:
  /// **'Focus: {tasks}'**
  String homeFocusPrefix(String tasks);

  /// No description provided for @homeNoDrivesTitle.
  ///
  /// In en, this message translates to:
  /// **'No drives logged yet'**
  String get homeNoDrivesTitle;

  /// No description provided for @homeNoDrivesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap START DRIVE from the passenger seat to time a session and follow live coaching cues.'**
  String get homeNoDrivesSubtitle;

  /// No description provided for @homeDriveBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'DRIVE'**
  String get homeDriveBadgeLabel;

  /// No description provided for @homeDayMinutes.
  ///
  /// In en, this message translates to:
  /// **'Day {minutes}m'**
  String homeDayMinutes(int minutes);

  /// No description provided for @homeNightMinutes.
  ///
  /// In en, this message translates to:
  /// **'Night {minutes}m'**
  String homeNightMinutes(int minutes);

  /// No description provided for @homeDayHours.
  ///
  /// In en, this message translates to:
  /// **'Day {hours}h'**
  String homeDayHours(String hours);

  /// No description provided for @homeNightHours.
  ///
  /// In en, this message translates to:
  /// **'Night {hours}h'**
  String homeNightHours(String hours);

  /// No description provided for @plateStateLearner.
  ///
  /// In en, this message translates to:
  /// **'{stateName} Learner'**
  String plateStateLearner(String stateName);

  /// No description provided for @plateHoldMet.
  ///
  /// In en, this message translates to:
  /// **'6-Mo Hold Met'**
  String get plateHoldMet;

  /// No description provided for @plateDaysToRoadTest.
  ///
  /// In en, this message translates to:
  /// **'{days}d to Road Test'**
  String plateDaysToRoadTest(int days);

  /// No description provided for @plateCustomizeVehicleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Customize Vehicle'**
  String get plateCustomizeVehicleTooltip;

  /// No description provided for @vehicleGarageTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize Your Ride'**
  String get vehicleGarageTitle;

  /// No description provided for @vehicleGarageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the vehicle silhouette & paint color for your highway tracker.'**
  String get vehicleGarageSubtitle;

  /// No description provided for @vehicleGarageSave.
  ///
  /// In en, this message translates to:
  /// **'Save Vehicle'**
  String get vehicleGarageSave;

  /// No description provided for @highwayRoadTop.
  ///
  /// In en, this message translates to:
  /// **'ROAD'**
  String get highwayRoadTop;

  /// No description provided for @highwayRoadBottom.
  ///
  /// In en, this message translates to:
  /// **'TEST'**
  String get highwayRoadBottom;

  /// No description provided for @checklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-drive check'**
  String get checklistTitle;

  /// No description provided for @checklistItemSeat.
  ///
  /// In en, this message translates to:
  /// **'Seat & steering wheel adjusted'**
  String get checklistItemSeat;

  /// No description provided for @checklistItemMirrors.
  ///
  /// In en, this message translates to:
  /// **'Mirrors set (rearview & side)'**
  String get checklistItemMirrors;

  /// No description provided for @checklistItemSeatbelts.
  ///
  /// In en, this message translates to:
  /// **'Seatbelts buckled'**
  String get checklistItemSeatbelts;

  /// No description provided for @checklistItemLights.
  ///
  /// In en, this message translates to:
  /// **'Lights, wipers & climate ready'**
  String get checklistItemLights;

  /// No description provided for @checklistItemPhone.
  ///
  /// In en, this message translates to:
  /// **'Learner\'s phone stowed away'**
  String get checklistItemPhone;

  /// No description provided for @checklistDontShow.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show before drives (can re-enable in Settings)'**
  String get checklistDontShow;

  /// No description provided for @checklistStartTimer.
  ///
  /// In en, this message translates to:
  /// **'START TIMER'**
  String get checklistStartTimer;

  /// No description provided for @roadmapCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Road to a full license'**
  String get roadmapCardTitle;

  /// No description provided for @roadmapStepProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}: {title}'**
  String roadmapStepProgress(int current, int total, String title);

  /// No description provided for @roadmapHoursOf.
  ///
  /// In en, this message translates to:
  /// **'{logged} of {required} hrs'**
  String roadmapHoursOf(int logged, int required);

  /// No description provided for @roadmapTestEligibleLower.
  ///
  /// In en, this message translates to:
  /// **'test eligible {date}'**
  String roadmapTestEligibleLower(String date);

  /// No description provided for @roadmapPermitHoldCompleteLower.
  ///
  /// In en, this message translates to:
  /// **'permit hold complete'**
  String get roadmapPermitHoldCompleteLower;

  /// No description provided for @roadmapGeneralOutline.
  ///
  /// In en, this message translates to:
  /// **'General outline. Check {stateName} rules for details.'**
  String roadmapGeneralOutline(String stateName);

  /// No description provided for @activeDriveTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Drive'**
  String get activeDriveTitle;

  /// No description provided for @activeDriveShortSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Short Session'**
  String get activeDriveShortSessionTitle;

  /// No description provided for @activeDriveShortSessionBody.
  ///
  /// In en, this message translates to:
  /// **'This drive session was less than 5 minutes. Do you want to log this time, or disregard it?'**
  String get activeDriveShortSessionBody;

  /// No description provided for @activeDriveLogTime.
  ///
  /// In en, this message translates to:
  /// **'Log Drive Time'**
  String get activeDriveLogTime;

  /// No description provided for @activeDriveContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue This Drive'**
  String get activeDriveContinue;

  /// No description provided for @activeDriveDisregard.
  ///
  /// In en, this message translates to:
  /// **'Disregard This Drive'**
  String get activeDriveDisregard;

  /// No description provided for @activeDriveStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop Driving Session?'**
  String get activeDriveStopTitle;

  /// No description provided for @activeDriveStopBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to stop the timer and review this session?'**
  String get activeDriveStopBody;

  /// No description provided for @activeDriveCurriculumTitle.
  ///
  /// In en, this message translates to:
  /// **'Driving Curriculum'**
  String get activeDriveCurriculumTitle;

  /// No description provided for @activeDriveTaskCount.
  ///
  /// In en, this message translates to:
  /// **'{count} tasks'**
  String activeDriveTaskCount(int count);

  /// No description provided for @activeDriveKeepAwakeOn.
  ///
  /// In en, this message translates to:
  /// **'Keep Screen Awake: ON'**
  String get activeDriveKeepAwakeOn;

  /// No description provided for @activeDriveKeepAwakeOff.
  ///
  /// In en, this message translates to:
  /// **'Keep Screen Awake: OFF'**
  String get activeDriveKeepAwakeOff;

  /// No description provided for @activeDriveKeepAwakeEnabledMsg.
  ///
  /// In en, this message translates to:
  /// **'Screen will stay awake during this drive.'**
  String get activeDriveKeepAwakeEnabledMsg;

  /// No description provided for @activeDriveKeepAwakeDisabledMsg.
  ///
  /// In en, this message translates to:
  /// **'Screen sleep restored to system default.'**
  String get activeDriveKeepAwakeDisabledMsg;

  /// No description provided for @activeDriveBrowseCurriculumTooltip.
  ///
  /// In en, this message translates to:
  /// **'Browse Curriculum'**
  String get activeDriveBrowseCurriculumTooltip;

  /// No description provided for @activeDriveBrowseAllButton.
  ///
  /// In en, this message translates to:
  /// **'Browse All 6 Phases & Lessons'**
  String get activeDriveBrowseAllButton;

  /// No description provided for @activeDriveTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'DRIVE TIME'**
  String get activeDriveTimeLabel;

  /// No description provided for @activeDriveDayBadge.
  ///
  /// In en, this message translates to:
  /// **'DAY'**
  String get activeDriveDayBadge;

  /// No description provided for @activeDriveNightBadge.
  ///
  /// In en, this message translates to:
  /// **'NIGHT'**
  String get activeDriveNightBadge;

  /// No description provided for @activeDrivePaused.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get activeDrivePaused;

  /// No description provided for @activeDriveResume.
  ///
  /// In en, this message translates to:
  /// **'RESUME'**
  String get activeDriveResume;

  /// No description provided for @activeDrivePause.
  ///
  /// In en, this message translates to:
  /// **'PAUSE'**
  String get activeDrivePause;

  /// No description provided for @activeDriveStopButton.
  ///
  /// In en, this message translates to:
  /// **'STOP DRIVE'**
  String get activeDriveStopButton;

  /// No description provided for @activeDrivePhaseHeader.
  ///
  /// In en, this message translates to:
  /// **'PHASE {number}: {title}'**
  String activeDrivePhaseHeader(int number, String title);

  /// No description provided for @activeDriveCoachingCueHeader.
  ///
  /// In en, this message translates to:
  /// **'PARENT COACHING CUE'**
  String get activeDriveCoachingCueHeader;

  /// No description provided for @activeDriveTasksForLesson.
  ///
  /// In en, this message translates to:
  /// **'Tasks for Lesson {number}'**
  String activeDriveTasksForLesson(String number);

  /// No description provided for @activeDriveTasksMarked.
  ///
  /// In en, this message translates to:
  /// **'{marked}/{total} Marked'**
  String activeDriveTasksMarked(int marked, int total);

  /// No description provided for @activeDriveViewRubricTooltip.
  ///
  /// In en, this message translates to:
  /// **'View Details & Rubric'**
  String get activeDriveViewRubricTooltip;

  /// No description provided for @activeDriveEvaluationRubric.
  ///
  /// In en, this message translates to:
  /// **'Evaluation Rubric:'**
  String get activeDriveEvaluationRubric;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Drive Summary'**
  String get summaryTitle;

  /// No description provided for @summaryTotalTimeMinutes.
  ///
  /// In en, this message translates to:
  /// **'Total Time: {minutes} minutes'**
  String summaryTotalTimeMinutes(int minutes);

  /// No description provided for @summaryTimeSplit.
  ///
  /// In en, this message translates to:
  /// **'Time Split (Editable)'**
  String get summaryTimeSplit;

  /// No description provided for @summaryTimeSplitHelper.
  ///
  /// In en, this message translates to:
  /// **'Auto-split from your drive\'s start & stop times using your Settings Night Window (zero GPS).'**
  String get summaryTimeSplitHelper;

  /// No description provided for @summaryDayMinutes.
  ///
  /// In en, this message translates to:
  /// **'Day Minutes'**
  String get summaryDayMinutes;

  /// No description provided for @summaryNightMinutes.
  ///
  /// In en, this message translates to:
  /// **'Night Minutes'**
  String get summaryNightMinutes;

  /// No description provided for @summaryActualDriveMinutes.
  ///
  /// In en, this message translates to:
  /// **'Actual drive: {minutes} min'**
  String summaryActualDriveMinutes(int minutes);

  /// No description provided for @summaryActualDriveUnderOneMin.
  ///
  /// In en, this message translates to:
  /// **'Actual drive: < 1 min'**
  String get summaryActualDriveUnderOneMin;

  /// No description provided for @summaryLoggedHours.
  ///
  /// In en, this message translates to:
  /// **'Logged: {hours} hrs'**
  String summaryLoggedHours(String hours);

  /// No description provided for @summaryDayHours.
  ///
  /// In en, this message translates to:
  /// **'Day Hours'**
  String get summaryDayHours;

  /// No description provided for @summaryNightHours.
  ///
  /// In en, this message translates to:
  /// **'Night Hours'**
  String get summaryNightHours;

  /// No description provided for @summaryLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get summaryLocationLabel;

  /// No description provided for @summaryLocationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Highway, Parking Lot'**
  String get summaryLocationHint;

  /// No description provided for @summaryRoadEnvironments.
  ///
  /// In en, this message translates to:
  /// **'Road Environments Practiced'**
  String get summaryRoadEnvironments;

  /// No description provided for @summarySupervisingDriver.
  ///
  /// In en, this message translates to:
  /// **'Supervising Driver'**
  String get summarySupervisingDriver;

  /// No description provided for @summaryWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get summaryWeather;

  /// No description provided for @summaryNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get summaryNotesLabel;

  /// No description provided for @summaryNotesHint.
  ///
  /// In en, this message translates to:
  /// **'What did you practice?'**
  String get summaryNotesHint;

  /// No description provided for @summarySaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Drive Log'**
  String get summarySaveButton;

  /// No description provided for @summaryDiscardButton.
  ///
  /// In en, this message translates to:
  /// **'Discard Session'**
  String get summaryDiscardButton;

  /// No description provided for @summarySkillsPracticedGraded.
  ///
  /// In en, this message translates to:
  /// **'Skills Practiced & Graded'**
  String get summarySkillsPracticedGraded;

  /// No description provided for @summaryTagSkills.
  ///
  /// In en, this message translates to:
  /// **'Tag Skills'**
  String get summaryTagSkills;

  /// No description provided for @summaryEditSkills.
  ///
  /// In en, this message translates to:
  /// **'Edit Skills'**
  String get summaryEditSkills;

  /// No description provided for @summaryNoSkillsTagged.
  ///
  /// In en, this message translates to:
  /// **'No skills tagged for this drive session.\nTap \"+ Tag Skills\" above to record progress.'**
  String get summaryNoSkillsTagged;

  /// No description provided for @summarySelectPracticedSkills.
  ///
  /// In en, this message translates to:
  /// **'Select Practiced Skills'**
  String get summarySelectPracticedSkills;

  /// No description provided for @summaryLessonNumber.
  ///
  /// In en, this message translates to:
  /// **'Lesson {number}'**
  String summaryLessonNumber(String number);

  /// No description provided for @summaryErrorNoActiveLearner.
  ///
  /// In en, this message translates to:
  /// **'Error: No active learner.'**
  String get summaryErrorNoActiveLearner;

  /// No description provided for @summaryBadgeUnlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Milestone Badge Unlocked!'**
  String get summaryBadgeUnlockedTitle;

  /// No description provided for @summaryAwesome.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get summaryAwesome;

  /// No description provided for @manualEditLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Log'**
  String get manualEditLogTitle;

  /// No description provided for @manualAddHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Missing Hours'**
  String get manualAddHoursTitle;

  /// No description provided for @manualDeleteLogTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Log'**
  String get manualDeleteLogTooltip;

  /// No description provided for @manualDeleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Entry?'**
  String get manualDeleteEntryTitle;

  /// No description provided for @manualDeleteEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this drive log? This action cannot be undone.'**
  String get manualDeleteEntryBody;

  /// No description provided for @manualEnterDurationError.
  ///
  /// In en, this message translates to:
  /// **'Please enter driving duration.'**
  String get manualEnterDurationError;

  /// No description provided for @manualManuallyAddedNote.
  ///
  /// In en, this message translates to:
  /// **'Manually added'**
  String get manualManuallyAddedNote;

  /// No description provided for @manualDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get manualDateLabel;

  /// No description provided for @manualStartTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get manualStartTimeLabel;

  /// No description provided for @manualDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration (Minutes)'**
  String get manualDurationLabel;

  /// No description provided for @manualDurationHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration (Hours)'**
  String get manualDurationHoursLabel;

  /// No description provided for @manualLegacyRoundedNote.
  ///
  /// In en, this message translates to:
  /// **'Originally logged as {minutes} min — rounded up to {hours}h'**
  String manualLegacyRoundedNote(int minutes, String hours);

  /// No description provided for @quarterHourTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {hours} hrs'**
  String quarterHourTotalLabel(String hours);

  /// No description provided for @manualSkillsPracticed.
  ///
  /// In en, this message translates to:
  /// **'Skills Practiced'**
  String get manualSkillsPracticed;

  /// No description provided for @manualAddTagSkills.
  ///
  /// In en, this message translates to:
  /// **'Add / Tag Skills'**
  String get manualAddTagSkills;

  /// No description provided for @manualTagPracticedSkills.
  ///
  /// In en, this message translates to:
  /// **'Tag Practiced Skills'**
  String get manualTagPracticedSkills;

  /// No description provided for @manualChangeGradeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change Grade / View Rubric'**
  String get manualChangeGradeTooltip;

  /// No description provided for @manualRemoveSkillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove Skill'**
  String get manualRemoveSkillTooltip;

  /// No description provided for @manualSelectMastery.
  ///
  /// In en, this message translates to:
  /// **'Select Level of Mastery:'**
  String get manualSelectMastery;

  /// No description provided for @manualFallbackLevel1.
  ///
  /// In en, this message translates to:
  /// **'Requires direct intervention / guidance'**
  String get manualFallbackLevel1;

  /// No description provided for @manualFallbackLevel2.
  ///
  /// In en, this message translates to:
  /// **'Executes safely with occasional verbal cues'**
  String get manualFallbackLevel2;

  /// No description provided for @manualFallbackLevel3.
  ///
  /// In en, this message translates to:
  /// **'Flawless execution without reminders'**
  String get manualFallbackLevel3;

  /// No description provided for @logbookLogPastTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add Drive'**
  String get logbookLogPastTooltip;

  /// No description provided for @logbookExportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export, Backup & Merge'**
  String get logbookExportTooltip;

  /// No description provided for @logbookMergedSummary.
  ///
  /// In en, this message translates to:
  /// **'Merged {added} new drives, {updated} updated, {evals} skill ratings!'**
  String logbookMergedSummary(int added, int updated, int evals);

  /// No description provided for @logbookNoLogsExport.
  ///
  /// In en, this message translates to:
  /// **'No drive logs to export.'**
  String get logbookNoLogsExport;

  /// No description provided for @logbookMenuPdf.
  ///
  /// In en, this message translates to:
  /// **'Printable driving log (PDF)'**
  String get logbookMenuPdf;

  /// No description provided for @logbookMenuBackup.
  ///
  /// In en, this message translates to:
  /// **'Back up (.shotgun)'**
  String get logbookMenuBackup;

  /// No description provided for @logbookMenuRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore or merge backup'**
  String get logbookMenuRestore;

  /// No description provided for @logbookEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your logbook is empty'**
  String get logbookEmptyTitle;

  /// No description provided for @logbookEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Completed drives and manual entries will appear here, ready to merge or print for the DMV.'**
  String get logbookEmptySubtitle;

  /// No description provided for @logbookMetricDrives.
  ///
  /// In en, this message translates to:
  /// **'DRIVES'**
  String get logbookMetricDrives;

  /// No description provided for @logbookMetricDay.
  ///
  /// In en, this message translates to:
  /// **'DAY'**
  String get logbookMetricDay;

  /// No description provided for @logbookMetricNight.
  ///
  /// In en, this message translates to:
  /// **'NIGHT'**
  String get logbookMetricNight;

  /// No description provided for @logbookSupPrefix.
  ///
  /// In en, this message translates to:
  /// **'Sup: {name}'**
  String logbookSupPrefix(String name);

  /// No description provided for @detailTitle.
  ///
  /// In en, this message translates to:
  /// **'Drive #{number} Details'**
  String detailTitle(int number);

  /// No description provided for @detailTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get detailTotalTime;

  /// No description provided for @detailDayTime.
  ///
  /// In en, this message translates to:
  /// **'Day Time'**
  String get detailDayTime;

  /// No description provided for @detailNightTime.
  ///
  /// In en, this message translates to:
  /// **'Night Time'**
  String get detailNightTime;

  /// No description provided for @detailDriveConditions.
  ///
  /// In en, this message translates to:
  /// **'Drive Conditions'**
  String get detailDriveConditions;

  /// No description provided for @detailRoadTypes.
  ///
  /// In en, this message translates to:
  /// **'Road Types'**
  String get detailRoadTypes;

  /// No description provided for @detailNotesObservations.
  ///
  /// In en, this message translates to:
  /// **'Notes & Observations'**
  String get detailNotesObservations;

  /// No description provided for @detailSkillsScored.
  ///
  /// In en, this message translates to:
  /// **'Skills Scored'**
  String get detailSkillsScored;

  /// No description provided for @detailNoSkillsScored.
  ///
  /// In en, this message translates to:
  /// **'No specific curriculum tasks were scored during this drive session.'**
  String get detailNoSkillsScored;

  /// No description provided for @detailGeneralSkills.
  ///
  /// In en, this message translates to:
  /// **'General Driving Skills'**
  String get detailGeneralSkills;

  /// No description provided for @detailEditThisLog.
  ///
  /// In en, this message translates to:
  /// **'Edit This Drive Log'**
  String get detailEditThisLog;

  /// No description provided for @coachFullTitle.
  ///
  /// In en, this message translates to:
  /// **'Curriculum & Skill Mastery'**
  String get coachFullTitle;

  /// No description provided for @coachTabRoadmap.
  ///
  /// In en, this message translates to:
  /// **'Roadmap'**
  String get coachTabRoadmap;

  /// No description provided for @coachTabSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get coachTabSkills;

  /// No description provided for @coachTabParentGuide.
  ///
  /// In en, this message translates to:
  /// **'Parent Guide'**
  String get coachTabParentGuide;

  /// No description provided for @coachCurriculumPhases.
  ///
  /// In en, this message translates to:
  /// **'Curriculum Phases'**
  String get coachCurriculumPhases;

  /// No description provided for @coachOverallMastery.
  ///
  /// In en, this message translates to:
  /// **'Overall Curriculum Mastery'**
  String get coachOverallMastery;

  /// No description provided for @coachMicroSkillsMastered.
  ///
  /// In en, this message translates to:
  /// **'{mastered} of {total} micro-skills mastered (Level 3)'**
  String coachMicroSkillsMastered(int mastered, int total);

  /// No description provided for @coachPhasesSummary.
  ///
  /// In en, this message translates to:
  /// **'6 Phases • 21 Lessons • Rubric Evaluated'**
  String get coachPhasesSummary;

  /// No description provided for @coachBadgesTitle.
  ///
  /// In en, this message translates to:
  /// **'Phase Milestone Badges'**
  String get coachBadgesTitle;

  /// No description provided for @coachBadgesUnlockedCount.
  ///
  /// In en, this message translates to:
  /// **'{earned}/6 Unlocked'**
  String coachBadgesUnlockedCount(int earned);

  /// No description provided for @coachBadgeUnlocked.
  ///
  /// In en, this message translates to:
  /// **'UNLOCKED'**
  String get coachBadgeUnlocked;

  /// No description provided for @coachBadgeDonePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Done'**
  String coachBadgeDonePercent(int percent);

  /// No description provided for @coachPhaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Phase {number}: {title}'**
  String coachPhaseTitle(int number, String title);

  /// No description provided for @coachPhaseTargetHours.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} hrs • {environment}'**
  String coachPhaseTargetHours(int min, int max, String environment);

  /// No description provided for @coachTasksMastered.
  ///
  /// In en, this message translates to:
  /// **'{mastered}/{total} tasks mastered'**
  String coachTasksMastered(int mastered, int total);

  /// No description provided for @coachPracticedTimes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Practiced 1 time} other{Practiced {count} times}}'**
  String coachPracticedTimes(int count);

  /// No description provided for @coachManualSetRating.
  ///
  /// In en, this message translates to:
  /// **'Manually Set / Update Rating:'**
  String get coachManualSetRating;

  /// No description provided for @coachAttributionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Curriculum & Framework Attributions'**
  String get coachAttributionsTitle;

  /// No description provided for @coachAttributionsIntro.
  ///
  /// In en, this message translates to:
  /// **'This structured curriculum is adapted from public domain teen driver education frameworks and standards, including:'**
  String get coachAttributionsIntro;

  /// No description provided for @coachStatMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get coachStatMastered;

  /// No description provided for @coachStatRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get coachStatRemaining;

  /// No description provided for @coachCatNeedsHelp.
  ///
  /// In en, this message translates to:
  /// **'Needs Help (Level 1)'**
  String get coachCatNeedsHelp;

  /// No description provided for @coachCatProficient.
  ///
  /// In en, this message translates to:
  /// **'Proficient (Level 2)'**
  String get coachCatProficient;

  /// No description provided for @coachCatMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered (Level 3)'**
  String get coachCatMastered;

  /// No description provided for @coachCatUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming / Untested Skills'**
  String get coachCatUpcoming;

  /// No description provided for @coachPhaseLessonRef.
  ///
  /// In en, this message translates to:
  /// **'Phase {phase} • Lesson {lesson}'**
  String coachPhaseLessonRef(int phase, String lesson);

  /// No description provided for @coachStateRequirementsTitle.
  ///
  /// In en, this message translates to:
  /// **'{stateName} ({stateCode}) Requirements'**
  String coachStateRequirementsTitle(String stateName, String stateCode);

  /// No description provided for @coachTotalHrsTotal.
  ///
  /// In en, this message translates to:
  /// **'{hours} hrs total'**
  String coachTotalHrsTotal(int hours);

  /// No description provided for @coachNoRequiredHours.
  ///
  /// In en, this message translates to:
  /// **'No required hours'**
  String get coachNoRequiredHours;

  /// No description provided for @coachNightHrsShort.
  ///
  /// In en, this message translates to:
  /// **'{hours} night'**
  String coachNightHrsShort(int hours);

  /// No description provided for @coachRecNightHrsShort.
  ///
  /// In en, this message translates to:
  /// **'Rec. {hours}+ night'**
  String coachRecNightHrsShort(int hours);

  /// No description provided for @coachTotalRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Required'**
  String get coachTotalRequiredLabel;

  /// No description provided for @coachNightRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Night Required'**
  String get coachNightRequiredLabel;

  /// No description provided for @coachRecNightHrsFull.
  ///
  /// In en, this message translates to:
  /// **'Rec. {hours}+ hrs'**
  String coachRecNightHrsFull(int hours);

  /// No description provided for @coachParentClassRequired.
  ///
  /// In en, this message translates to:
  /// **'• Parent / guardian orientation class required in this state.'**
  String get coachParentClassRequired;

  /// No description provided for @coachWeatherRequired.
  ///
  /// In en, this message translates to:
  /// **'• Inclement weather practice required in this state.'**
  String get coachWeatherRequired;

  /// No description provided for @coachOfficialDmvButton.
  ///
  /// In en, this message translates to:
  /// **'Official {stateName} DMV/RMV (.gov)'**
  String coachOfficialDmvButton(String stateName);

  /// No description provided for @coachRulesLastVerified.
  ///
  /// In en, this message translates to:
  /// **'Rules last verified: {date}'**
  String coachRulesLastVerified(String date);

  /// No description provided for @coachReportError.
  ///
  /// In en, this message translates to:
  /// **'Report an error'**
  String get coachReportError;

  /// No description provided for @coachPlaybookHeader.
  ///
  /// In en, this message translates to:
  /// **'PASSENGER-SEAT COACHING PLAYBOOK'**
  String get coachPlaybookHeader;

  /// No description provided for @coachTip1Title.
  ///
  /// In en, this message translates to:
  /// **'Use \"Action + Location\" Directions'**
  String get coachTip1Title;

  /// No description provided for @coachTip1Body.
  ///
  /// In en, this message translates to:
  /// **'Give directions early and specifically: say \"At the next stop sign, turn right\" instead of \"Turn right up here!\"'**
  String get coachTip1Body;

  /// No description provided for @coachTip2Title.
  ///
  /// In en, this message translates to:
  /// **'Agree on an Emergency Stop Word'**
  String get coachTip2Title;

  /// No description provided for @coachTip2Body.
  ///
  /// In en, this message translates to:
  /// **'Before pulling out, agree on one non-negotiable stop word (e.g. \"FREEZE\" or \"STOP NOW\"). If you say it, the driver brakes immediately with zero debate.'**
  String get coachTip2Body;

  /// No description provided for @coachTip3Title.
  ///
  /// In en, this message translates to:
  /// **'Debrief Parked — Don\'t Lecture in Traffic'**
  String get coachTip3Title;

  /// No description provided for @coachTip3Body.
  ///
  /// In en, this message translates to:
  /// **'While moving, keep feedback calm, short, and actionable. Save detailed reviews and rubric scoring for once the car is safely in Park.'**
  String get coachTip3Body;

  /// No description provided for @coachTip4Title.
  ///
  /// In en, this message translates to:
  /// **'Build 12–15 Second Visual Lead Time'**
  String get coachTip4Title;

  /// No description provided for @coachTip4Body.
  ///
  /// In en, this message translates to:
  /// **'Ask your learner to call out hazards 1–2 blocks ahead (brake lights, opening doors, pedestrians, stale green lights) so they stop staring at the hood.'**
  String get coachTip4Body;

  /// No description provided for @coachDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Independent coaching aid by {publisher}. Not affiliated with any state RMV or DMV. Always confirm current rules with your state\'s official .gov site.'**
  String coachDisclaimer(String publisher);

  /// No description provided for @coachRoadTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Road Test Day Checklist'**
  String get coachRoadTestTitle;

  /// No description provided for @coachRoadTestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Documents, vehicle check & common fail points'**
  String get coachRoadTestSubtitle;

  /// No description provided for @coachRoadTestBringHeading.
  ///
  /// In en, this message translates to:
  /// **'What to bring'**
  String get coachRoadTestBringHeading;

  /// No description provided for @coachRoadTestBring1.
  ///
  /// In en, this message translates to:
  /// **'Valid learner\'s permit and required ID / application forms.'**
  String get coachRoadTestBring1;

  /// No description provided for @coachRoadTestBring2.
  ///
  /// In en, this message translates to:
  /// **'Signed printable driving log (export PDF from Logbook or Settings).'**
  String get coachRoadTestBring2;

  /// No description provided for @coachRoadTestBring3.
  ///
  /// In en, this message translates to:
  /// **'Licensed sponsor (21+ with 1+ year licensed) and their license.'**
  String get coachRoadTestBring3;

  /// No description provided for @coachRoadTestBring4.
  ///
  /// In en, this message translates to:
  /// **'Current vehicle registration and proof of insurance.'**
  String get coachRoadTestBring4;

  /// No description provided for @coachRoadTestVehicleHeading.
  ///
  /// In en, this message translates to:
  /// **'Vehicle check (examiners inspect before starting)'**
  String get coachRoadTestVehicleHeading;

  /// No description provided for @coachRoadTestVehicle1.
  ///
  /// In en, this message translates to:
  /// **'Brake lights, turn signals, headlights, horn, and wipers all work.'**
  String get coachRoadTestVehicle1;

  /// No description provided for @coachRoadTestVehicle2.
  ///
  /// In en, this message translates to:
  /// **'Valid inspection sticker, no cracked windshield blocking view, and safe tire tread.'**
  String get coachRoadTestVehicle2;

  /// No description provided for @coachRoadTestVehicle3.
  ///
  /// In en, this message translates to:
  /// **'Center-accessible emergency / parking brake (required in states like MA).'**
  String get coachRoadTestVehicle3;

  /// No description provided for @coachRoadTestVehicle4.
  ///
  /// In en, this message translates to:
  /// **'Clean passenger seat and dashboard free of warning lights.'**
  String get coachRoadTestVehicle4;

  /// No description provided for @coachRoadTestFailHeading.
  ///
  /// In en, this message translates to:
  /// **'Common automatic fail mistakes'**
  String get coachRoadTestFailHeading;

  /// No description provided for @coachRoadTestFail1.
  ///
  /// In en, this message translates to:
  /// **'Rolling through a stop sign instead of coming to a full, dead stop.'**
  String get coachRoadTestFail1;

  /// No description provided for @coachRoadTestFail2.
  ///
  /// In en, this message translates to:
  /// **'Skipping shoulder / blind-spot checks on lane changes, merges, or pulling out.'**
  String get coachRoadTestFail2;

  /// No description provided for @coachRoadTestFail3.
  ///
  /// In en, this message translates to:
  /// **'Failing to yield to pedestrians in crosswalks or oncoming traffic on left turns.'**
  String get coachRoadTestFail3;

  /// No description provided for @coachRoadTestFail4.
  ///
  /// In en, this message translates to:
  /// **'Speeding in a school or residential zone, or hitting a curb during parking.'**
  String get coachRoadTestFail4;

  /// No description provided for @settingsSectionProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get settingsSectionProfile;

  /// No description provided for @settingsSectionDrivingGoals.
  ///
  /// In en, this message translates to:
  /// **'Driving & goals'**
  String get settingsSectionDrivingGoals;

  /// No description provided for @settingsSectionBackupExport.
  ///
  /// In en, this message translates to:
  /// **'Backup & export'**
  String get settingsSectionBackupExport;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsSectionAbout;

  /// No description provided for @settingsSectionDangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get settingsSectionDangerZone;

  /// No description provided for @settingsYouSupervisor.
  ///
  /// In en, this message translates to:
  /// **'You (supervisor)'**
  String get settingsYouSupervisor;

  /// No description provided for @settingsLearner.
  ///
  /// In en, this message translates to:
  /// **'Learner'**
  String get settingsLearner;

  /// No description provided for @settingsRenameLearner.
  ///
  /// In en, this message translates to:
  /// **'Rename learner'**
  String get settingsRenameLearner;

  /// No description provided for @settingsAddAnotherLearner.
  ///
  /// In en, this message translates to:
  /// **'Add another learner'**
  String get settingsAddAnotherLearner;

  /// No description provided for @settingsDeleteLearnerMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete learner'**
  String get settingsDeleteLearnerMenu;

  /// No description provided for @settingsSwitchLearner.
  ///
  /// In en, this message translates to:
  /// **'Switch learner'**
  String get settingsSwitchLearner;

  /// No description provided for @settingsState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get settingsState;

  /// No description provided for @settingsPermitIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Permit issue date'**
  String get settingsPermitIssueDate;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLanguageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get settingsLanguageSpanish;

  /// No description provided for @settingsLanguagePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Português (Brasil)'**
  String get settingsLanguagePortuguese;

  /// No description provided for @settingsLanguageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get settingsLanguageFrench;

  /// No description provided for @settingsTargetHours.
  ///
  /// In en, this message translates to:
  /// **'Target hours'**
  String get settingsTargetHours;

  /// No description provided for @settingsNightStarts.
  ///
  /// In en, this message translates to:
  /// **'Night driving starts'**
  String get settingsNightStarts;

  /// No description provided for @settingsNightEnds.
  ///
  /// In en, this message translates to:
  /// **'Night driving ends'**
  String get settingsNightEnds;

  /// No description provided for @settingsNightWindowHelper.
  ///
  /// In en, this message translates to:
  /// **'Uses your device clock (zero GPS) to auto-split Day vs. Night minutes from each drive\'s start & stop times.'**
  String get settingsNightWindowHelper;

  /// No description provided for @settingsPreDriveChecklist.
  ///
  /// In en, this message translates to:
  /// **'Pre-drive checklist'**
  String get settingsPreDriveChecklist;

  /// No description provided for @settingsBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drives, skills and badges'**
  String get settingsBackupSubtitle;

  /// No description provided for @settingsStateDmv.
  ///
  /// In en, this message translates to:
  /// **'{stateName} DMV/RMV'**
  String settingsStateDmv(String stateName);

  /// No description provided for @settingsWebsiteGuide.
  ///
  /// In en, this message translates to:
  /// **'Website & user guide'**
  String get settingsWebsiteGuide;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsCurriculumSources.
  ///
  /// In en, this message translates to:
  /// **'Curriculum sources'**
  String get settingsCurriculumSources;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsIndependentDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Independent app by {publisher}. Not affiliated with any state RMV or DMV.'**
  String settingsIndependentDisclaimer(String publisher);

  /// No description provided for @settingsWipeAllData.
  ///
  /// In en, this message translates to:
  /// **'Wipe all app data'**
  String get settingsWipeAllData;

  /// No description provided for @settingsEditTargetHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Target Hours'**
  String get settingsEditTargetHoursTitle;

  /// No description provided for @settingsTotalSupervisedHours.
  ///
  /// In en, this message translates to:
  /// **'Total Supervised Hours'**
  String get settingsTotalSupervisedHours;

  /// No description provided for @settingsNightDrivingHours.
  ///
  /// In en, this message translates to:
  /// **'Night Driving Hours'**
  String get settingsNightDrivingHours;

  /// No description provided for @settingsEditLearnerNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Learner Name'**
  String get settingsEditLearnerNameTitle;

  /// No description provided for @settingsAddNewLearnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Learner'**
  String get settingsAddNewLearnerTitle;

  /// No description provided for @settingsAddNewLearnerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Sarah'**
  String get settingsAddNewLearnerHint;

  /// No description provided for @settingsDeleteLearnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Learner?'**
  String get settingsDeleteLearnerTitle;

  /// No description provided for @settingsDeleteLearnerBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\" and all their associated driving logs?'**
  String settingsDeleteLearnerBody(String name);

  /// No description provided for @settingsThisLearner.
  ///
  /// In en, this message translates to:
  /// **'this learner'**
  String get settingsThisLearner;

  /// No description provided for @settingsWipeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Wipe all app data?'**
  String get settingsWipeDialogTitle;

  /// No description provided for @settingsWipeDialogBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes all learners, driving logs, and skill progress on this device. This cannot be undone.'**
  String get settingsWipeDialogBody;

  /// No description provided for @settingsWipeConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm'**
  String get settingsWipeConfirmLabel;

  /// No description provided for @settingsWipeConfirmKeyword.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get settingsWipeConfirmKeyword;

  /// No description provided for @settingsWipeButton.
  ///
  /// In en, this message translates to:
  /// **'Wipe data'**
  String get settingsWipeButton;

  /// No description provided for @settingsNoLearnerBackup.
  ///
  /// In en, this message translates to:
  /// **'No learner profile available to back up.'**
  String get settingsNoLearnerBackup;

  /// No description provided for @settingsSelectLearnerFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select or create a learner profile first.'**
  String get settingsSelectLearnerFirst;

  /// No description provided for @settingsMergedBackup.
  ///
  /// In en, this message translates to:
  /// **'Merged backup: {added} new drives, {updated} updated, {evals} skill ratings!'**
  String settingsMergedBackup(int added, int updated, int evals);

  /// No description provided for @settingsYourNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get settingsYourNameTitle;

  /// No description provided for @settingsNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get settingsNameLabel;

  /// No description provided for @settingsNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Mom, Dad, or full name'**
  String get settingsNameHint;

  /// No description provided for @settingsInitialsLabel.
  ///
  /// In en, this message translates to:
  /// **'Initials (for the PDF log)'**
  String get settingsInitialsLabel;

  /// No description provided for @settingsInitialsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., JS'**
  String get settingsInitialsHint;

  /// No description provided for @settingsNoLogsPdf.
  ///
  /// In en, this message translates to:
  /// **'No drive logs available to export.'**
  String get settingsNoLogsPdf;

  /// No description provided for @settingsSearchStateHint.
  ///
  /// In en, this message translates to:
  /// **'Search state or code (e.g. MA)'**
  String get settingsSearchStateHint;

  /// No description provided for @settingsNoMatchingStates.
  ///
  /// In en, this message translates to:
  /// **'No matching states'**
  String get settingsNoMatchingStates;

  /// No description provided for @goalReachedBadge.
  ///
  /// In en, this message translates to:
  /// **'GOAL REACHED'**
  String get goalReachedBadge;

  /// No description provided for @goalReachedTitle.
  ///
  /// In en, this message translates to:
  /// **'All required hours logged'**
  String get goalReachedTitle;

  /// No description provided for @goalReachedBodyWithNight.
  ///
  /// In en, this message translates to:
  /// **'{learnerName} has logged the {totalHours} hours (including {nightHours} night hours) required for {stateName}. Take a moment to celebrate this milestone together.'**
  String goalReachedBodyWithNight(
    String learnerName,
    int totalHours,
    int nightHours,
    String stateName,
  );

  /// No description provided for @goalReachedBodyNoNight.
  ///
  /// In en, this message translates to:
  /// **'{learnerName} has logged the {totalHours} supervised hours required for {stateName}. Take a moment to celebrate this milestone together.'**
  String goalReachedBodyNoNight(
    String learnerName,
    int totalHours,
    String stateName,
  );

  /// No description provided for @goalReachedTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total hours'**
  String get goalReachedTotalLabel;

  /// No description provided for @goalReachedNightLabel.
  ///
  /// In en, this message translates to:
  /// **'Night hours'**
  String get goalReachedNightLabel;

  /// No description provided for @goalReachedDrivesLabel.
  ///
  /// In en, this message translates to:
  /// **'Drives logged'**
  String get goalReachedDrivesLabel;

  /// No description provided for @goalReachedExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export Official PDF Log'**
  String get goalReachedExportPdf;

  /// No description provided for @homeHoursCompleteReady.
  ///
  /// In en, this message translates to:
  /// **'Required hours complete · Export PDF'**
  String get homeHoursCompleteReady;

  /// No description provided for @homeTotalMetNightRemaining.
  ///
  /// In en, this message translates to:
  /// **'Total hours met · {hours} night hrs left'**
  String homeTotalMetNightRemaining(String hours);

  /// No description provided for @roadmapNightRemainingLower.
  ///
  /// In en, this message translates to:
  /// **'{hours} night hrs left'**
  String roadmapNightRemainingLower(String hours);

  /// No description provided for @pdfExportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Printable Driving Log'**
  String get pdfExportDialogTitle;

  /// No description provided for @pdfExportLearnerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Learner Full Name'**
  String get pdfExportLearnerNameLabel;

  /// No description provided for @pdfExportLearnerNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Confirm this matches the name on the learner\'s permit.'**
  String get pdfExportLearnerNameHelper;

  /// No description provided for @pdfExportIncludeInitialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Blank Initials column'**
  String get pdfExportIncludeInitialsTitle;

  /// No description provided for @pdfExportInitialsStateRequired.
  ///
  /// In en, this message translates to:
  /// **'On by default for {stateName} (per-drive initials/signature).'**
  String pdfExportInitialsStateRequired(String stateName);

  /// No description provided for @pdfExportInitialsStateOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional — not required per drive in {stateName}.'**
  String pdfExportInitialsStateOptional(String stateName);

  /// No description provided for @pdfExportEditReminder.
  ///
  /// In en, this message translates to:
  /// **'Need to fix a date, duration, or condition? You can edit individual drive sessions in the Logbook before exporting.'**
  String get pdfExportEditReminder;

  /// No description provided for @pdfExportConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get pdfExportConfirmButton;

  /// No description provided for @pdfExportPermitDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Permit Issue Date (Optional)'**
  String get pdfExportPermitDateLabel;

  /// No description provided for @pdfExportPermitDateBlankHint.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to write in after printing'**
  String get pdfExportPermitDateBlankHint;

  /// No description provided for @pdfExportClearDateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get pdfExportClearDateTooltip;

  /// No description provided for @activeDriveNotifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Active Drive Timer'**
  String get activeDriveNotifChannelName;

  /// No description provided for @activeDriveNotifChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Shows a live timer in the status bar and lock screen when you leave the app during an active drive.'**
  String get activeDriveNotifChannelDesc;

  /// No description provided for @activeDriveNotifRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Drive'**
  String get activeDriveNotifRunningTitle;

  /// No description provided for @activeDriveNotifRunningBody.
  ///
  /// In en, this message translates to:
  /// **'Drive timer running — tap to return to {appName}'**
  String activeDriveNotifRunningBody(String appName);

  /// No description provided for @activeDriveNotifPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Drive Paused'**
  String get activeDriveNotifPausedTitle;

  /// No description provided for @activeDriveNotifPausedBody.
  ///
  /// In en, this message translates to:
  /// **'Paused at {time} — tap to return to {appName}'**
  String activeDriveNotifPausedBody(String time, String appName);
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
      <String>['en', 'es', 'fr', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
