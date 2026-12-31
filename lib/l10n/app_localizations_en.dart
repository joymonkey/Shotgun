// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String appTitle(String appName) {
    return '$appName';
  }

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navLogbook => 'Logbook';

  @override
  String get navCoach => 'Coach';

  @override
  String get navSettings => 'Settings';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClose => 'Close';

  @override
  String get commonDone => 'Done';

  @override
  String get commonBack => 'Back';

  @override
  String get commonSkip => 'Skip';

  @override
  String get commonStop => 'Stop';

  @override
  String get commonNotSet => 'Not set';

  @override
  String get commonNotRecorded => 'Not recorded';

  @override
  String get commonNotSpecified => 'Not specified';

  @override
  String get commonNone => 'None';

  @override
  String get commonActive => 'Active';

  @override
  String get commonSkills => 'Skills';

  @override
  String get commonSupervisor => 'Supervisor';

  @override
  String get weatherClear => 'Clear / Dry';

  @override
  String get weatherRainLight => 'Light Rain / Wet Roads';

  @override
  String get weatherRainHeavy => 'Heavy Rain / Downpour';

  @override
  String get weatherSnowIce => 'Snow / Ice / Slush';

  @override
  String get weatherFog => 'Fog / Low Visibility';

  @override
  String get weatherWind => 'High Wind';

  @override
  String get roadParkingLot => 'Parking Lot';

  @override
  String get roadResidential => 'Residential';

  @override
  String get roadUrban => 'Urban / Multi-Lane';

  @override
  String get roadRural => 'Rural / Country';

  @override
  String get roadHighway => 'Highway / Expressway';

  @override
  String get vehicleSedan => 'Sedan';

  @override
  String get vehicleHatchback => 'Hatchback';

  @override
  String get vehicleSuv => 'SUV';

  @override
  String get vehiclePickup => 'Pickup';

  @override
  String get vehicleWagon => 'Wagon';

  @override
  String get vehicleCoupe => 'Coupe';

  @override
  String get vehicleMinivan => 'Minivan';

  @override
  String get ratingNeedsHelp => 'Needs Help';

  @override
  String get ratingProficient => 'Proficient';

  @override
  String get ratingIndependent => 'Independent';

  @override
  String get ratingIndependentMastered => 'Independent / Mastered';

  @override
  String get ratingNotGraded => 'Not Graded';

  @override
  String get onboardingTagline => '100% Offline  •  Zero GPS  •  Zero Accounts';

  @override
  String get onboardingStep1 => '1. Profile & State';

  @override
  String get onboardingStep2 => '2. How It Works';

  @override
  String get onboardingLearnerNameLabel => 'Learner\'s Name';

  @override
  String get onboardingLearnerNameHint => 'e.g., Alex';

  @override
  String get onboardingLearnerNameError => 'Enter learner name';

  @override
  String get onboardingSupervisorNameLabel => 'Your Name (Supervising Driver)';

  @override
  String get onboardingSupervisorNameHint => 'e.g., Mom, Dad, or Full Name';

  @override
  String get onboardingSupervisorNameError => 'Enter supervisor name';

  @override
  String get onboardingStateRulesLabel => 'State Licensing Rules';

  @override
  String onboardingStateRequirementsHeader(String stateName) {
    return '$stateName REQUIREMENTS';
  }

  @override
  String onboardingTotalHours(String value) {
    return 'Total: $value';
  }

  @override
  String onboardingNightHours(String value) {
    return 'Night: $value';
  }

  @override
  String onboardingHoursCount(int hours) {
    return '$hours hrs';
  }

  @override
  String get onboardingNoMin => 'No min';

  @override
  String get onboardingRecommended => 'Recommended';

  @override
  String get onboardingPermitDateLabel => 'Permit Issue Date (Optional)';

  @override
  String get onboardingPermitDateHint => 'Tap to track 6-month holding period';

  @override
  String get onboardingNextButton => 'Next: How It Works';

  @override
  String onboardingGuideTitle(String appName) {
    return 'How $appName Works';
  }

  @override
  String get onboardingGuideSubtitle =>
      'A quick overview before your first supervised drive.';

  @override
  String get onboardingCardHoursTitle => 'Log Supervised Hours';

  @override
  String get onboardingCardHoursBody =>
      'Time your learner\'s drives privately offline and export a printable driving log when ready for their road test.';

  @override
  String get onboardingCardCurriculumTitle => 'Phases, Lessons & Tasks';

  @override
  String get onboardingCardCurriculumBody =>
      'Progress at your learner\'s pace through 6 structured Phases broken into focused Lessons and bite-sized Tasks you can rate on the go.';

  @override
  String get onboardingCardCuesTitle => 'Supervisor Cues';

  @override
  String get onboardingCardCuesBody =>
      'Short passenger-seat coaching prompts remind you what to focus on during a drive—keep feedback calm and debrief once parked.';

  @override
  String get onboardingTrackerTitle => 'Your Highway Progress Tracker';

  @override
  String get onboardingTrackerSubtitle =>
      'Choose the vehicle silhouette & paint color that drives toward the Road Test sign as you log hours.';

  @override
  String get onboardingVehicleStyle => 'VEHICLE STYLE';

  @override
  String get onboardingPaintColor => 'PAINT COLOR';

  @override
  String onboardingDisclaimer(String appName, String publisher) {
    return '$appName is a practice log and coaching companion by $publisher—not a primary teaching aid or replacement for professional driving instruction, and not affiliated with any state RMV/DMV. Always verify current licensing requirements with your state.';
  }

  @override
  String get onboardingLetsDrive => 'Let\'s Drive';

  @override
  String get homeStartDrive => 'START DRIVE';

  @override
  String get homeResumeDrive => 'RESUME DRIVE';

  @override
  String get homeLogPast => 'Add Drive';

  @override
  String get homeRecentDrives => 'RECENT DRIVES';

  @override
  String get homeOpenLogbook => 'Open Logbook';

  @override
  String homeViewAll(int count) {
    return 'View All ($count)';
  }

  @override
  String get homeDrivePaused => 'DRIVE PAUSED';

  @override
  String get homeActiveDriveRunning => 'ACTIVE DRIVE RUNNING';

  @override
  String homeElapsedTapToOpen(String time) {
    return '$time elapsed — tap to open cockpit';
  }

  @override
  String get homeSupervisedHours => 'SUPERVISED HOURS';

  @override
  String homeOfTotalHrs(int hours) {
    return '/ $hours hrs';
  }

  @override
  String get homeHrsLogged => 'hrs logged';

  @override
  String get homeNightLabel => 'Night';

  @override
  String homeSkillsCount(int earned) {
    return 'Skills ($earned/6)';
  }

  @override
  String homeTestEligible(String date) {
    return 'Test eligible $date';
  }

  @override
  String get homePermitHoldComplete => 'Permit hold complete';

  @override
  String homeHrsPerWeek(String rate) {
    return '$rate hrs/wk';
  }

  @override
  String homeEstDate(String date) {
    return ' · est. $date';
  }

  @override
  String homePracticeTodayPhase(int number) {
    return 'PRACTICE TODAY • PHASE $number';
  }

  @override
  String homeLessonTitle(String number, String title) {
    return 'Lesson $number: $title';
  }

  @override
  String homeFocusPrefix(String tasks) {
    return 'Focus: $tasks';
  }

  @override
  String get homeNoDrivesTitle => 'No drives logged yet';

  @override
  String get homeNoDrivesSubtitle =>
      'Tap START DRIVE from the passenger seat to time a session and follow live coaching cues.';

  @override
  String get homeDriveBadgeLabel => 'DRIVE';

  @override
  String homeDayMinutes(int minutes) {
    return 'Day ${minutes}m';
  }

  @override
  String homeNightMinutes(int minutes) {
    return 'Night ${minutes}m';
  }

  @override
  String homeDayHours(String hours) {
    return 'Day ${hours}h';
  }

  @override
  String homeNightHours(String hours) {
    return 'Night ${hours}h';
  }

  @override
  String plateStateLearner(String stateName) {
    return '$stateName Learner';
  }

  @override
  String get plateHoldMet => '6-Mo Hold Met';

  @override
  String plateDaysToRoadTest(int days) {
    return '${days}d to Road Test';
  }

  @override
  String get plateCustomizeVehicleTooltip => 'Customize Vehicle';

  @override
  String get vehicleGarageTitle => 'Customize Your Ride';

  @override
  String get vehicleGarageSubtitle =>
      'Choose the vehicle silhouette & paint color for your highway tracker.';

  @override
  String get vehicleGarageSave => 'Save Vehicle';

  @override
  String get highwayRoadTop => 'ROAD';

  @override
  String get highwayRoadBottom => 'TEST';

  @override
  String get checklistTitle => 'Pre-drive check';

  @override
  String get checklistItemSeat => 'Seat & steering wheel adjusted';

  @override
  String get checklistItemMirrors => 'Mirrors set (rearview & side)';

  @override
  String get checklistItemSeatbelts => 'Seatbelts buckled';

  @override
  String get checklistItemLights => 'Lights, wipers & climate ready';

  @override
  String get checklistItemPhone => 'Learner\'s phone stowed away';

  @override
  String get checklistDontShow =>
      'Don\'t show before drives (can re-enable in Settings)';

  @override
  String get checklistStartTimer => 'START TIMER';

  @override
  String get roadmapCardTitle => 'Road to a full license';

  @override
  String roadmapStepProgress(int current, int total, String title) {
    return 'Step $current of $total: $title';
  }

  @override
  String roadmapHoursOf(int logged, int required) {
    return '$logged of $required hrs';
  }

  @override
  String roadmapTestEligibleLower(String date) {
    return 'test eligible $date';
  }

  @override
  String get roadmapPermitHoldCompleteLower => 'permit hold complete';

  @override
  String roadmapGeneralOutline(String stateName) {
    return 'General outline. Check $stateName rules for details.';
  }

  @override
  String get activeDriveTitle => 'Active Drive';

  @override
  String get activeDriveShortSessionTitle => 'Short Session';

  @override
  String get activeDriveShortSessionBody =>
      'This drive session was less than 5 minutes. Do you want to log this time, or disregard it?';

  @override
  String get activeDriveLogTime => 'Log Drive Time';

  @override
  String get activeDriveContinue => 'Continue This Drive';

  @override
  String get activeDriveDisregard => 'Disregard This Drive';

  @override
  String get activeDriveStopTitle => 'Stop Driving Session?';

  @override
  String get activeDriveStopBody =>
      'Are you sure you want to stop the timer and review this session?';

  @override
  String get activeDriveCurriculumTitle => 'Driving Curriculum';

  @override
  String activeDriveTaskCount(int count) {
    return '$count tasks';
  }

  @override
  String get activeDriveKeepAwakeOn => 'Keep Screen Awake: ON';

  @override
  String get activeDriveKeepAwakeOff => 'Keep Screen Awake: OFF';

  @override
  String get activeDriveKeepAwakeEnabledMsg =>
      'Screen will stay awake during this drive.';

  @override
  String get activeDriveKeepAwakeDisabledMsg =>
      'Screen sleep restored to system default.';

  @override
  String get activeDriveBrowseCurriculumTooltip => 'Browse Curriculum';

  @override
  String get activeDriveBrowseAllButton => 'Browse All 6 Phases & Lessons';

  @override
  String get activeDriveTimeLabel => 'DRIVE TIME';

  @override
  String get activeDriveDayBadge => 'DAY';

  @override
  String get activeDriveNightBadge => 'NIGHT';

  @override
  String get activeDrivePaused => 'PAUSED';

  @override
  String get activeDriveResume => 'RESUME';

  @override
  String get activeDrivePause => 'PAUSE';

  @override
  String get activeDriveStopButton => 'STOP DRIVE';

  @override
  String activeDrivePhaseHeader(int number, String title) {
    return 'PHASE $number: $title';
  }

  @override
  String get activeDriveCoachingCueHeader => 'PARENT COACHING CUE';

  @override
  String activeDriveTasksForLesson(String number) {
    return 'Tasks for Lesson $number';
  }

  @override
  String activeDriveTasksMarked(int marked, int total) {
    return '$marked/$total Marked';
  }

  @override
  String get activeDriveViewRubricTooltip => 'View Details & Rubric';

  @override
  String get activeDriveEvaluationRubric => 'Evaluation Rubric:';

  @override
  String get summaryTitle => 'Drive Summary';

  @override
  String summaryTotalTimeMinutes(int minutes) {
    return 'Total Time: $minutes minutes';
  }

  @override
  String get summaryTimeSplit => 'Time Split (Editable)';

  @override
  String get summaryTimeSplitHelper =>
      'Auto-split from your drive\'s start & stop times using your Settings Night Window (zero GPS).';

  @override
  String get summaryDayMinutes => 'Day Minutes';

  @override
  String get summaryNightMinutes => 'Night Minutes';

  @override
  String summaryActualDriveMinutes(int minutes) {
    return 'Actual drive: $minutes min';
  }

  @override
  String get summaryActualDriveUnderOneMin => 'Actual drive: < 1 min';

  @override
  String summaryLoggedHours(String hours) {
    return 'Logged: $hours hrs';
  }

  @override
  String get summaryDayHours => 'Day Hours';

  @override
  String get summaryNightHours => 'Night Hours';

  @override
  String get summaryLocationLabel => 'Location';

  @override
  String get summaryLocationHint => 'e.g., Highway, Parking Lot';

  @override
  String get summaryRoadEnvironments => 'Road Environments Practiced';

  @override
  String get summarySupervisingDriver => 'Supervising Driver';

  @override
  String get summaryWeather => 'Weather';

  @override
  String get summaryNotesLabel => 'Notes';

  @override
  String get summaryNotesHint => 'What did you practice?';

  @override
  String get summarySaveButton => 'Save Drive Log';

  @override
  String get summaryDiscardButton => 'Discard Session';

  @override
  String get summarySkillsPracticedGraded => 'Skills Practiced & Graded';

  @override
  String get summaryTagSkills => 'Tag Skills';

  @override
  String get summaryEditSkills => 'Edit Skills';

  @override
  String get summaryNoSkillsTagged =>
      'No skills tagged for this drive session.\nTap \"+ Tag Skills\" above to record progress.';

  @override
  String get summarySelectPracticedSkills => 'Select Practiced Skills';

  @override
  String summaryLessonNumber(String number) {
    return 'Lesson $number';
  }

  @override
  String get summaryErrorNoActiveLearner => 'Error: No active learner.';

  @override
  String get summaryBadgeUnlockedTitle => 'Milestone Badge Unlocked!';

  @override
  String get summaryAwesome => 'Awesome!';

  @override
  String get manualEditLogTitle => 'Edit Log';

  @override
  String get manualAddHoursTitle => 'Add Missing Hours';

  @override
  String get manualDeleteLogTooltip => 'Delete Log';

  @override
  String get manualDeleteEntryTitle => 'Delete Entry?';

  @override
  String get manualDeleteEntryBody =>
      'Are you sure you want to delete this drive log? This action cannot be undone.';

  @override
  String get manualEnterDurationError => 'Please enter driving duration.';

  @override
  String get manualManuallyAddedNote => 'Manually added';

  @override
  String get manualDateLabel => 'Date';

  @override
  String get manualStartTimeLabel => 'Start Time';

  @override
  String get manualDurationLabel => 'Duration (Minutes)';

  @override
  String get manualDurationHoursLabel => 'Duration (Hours)';

  @override
  String manualLegacyRoundedNote(int minutes, String hours) {
    return 'Originally logged as $minutes min — rounded up to ${hours}h';
  }

  @override
  String quarterHourTotalLabel(String hours) {
    return 'Total: $hours hrs';
  }

  @override
  String get manualSkillsPracticed => 'Skills Practiced';

  @override
  String get manualAddTagSkills => 'Add / Tag Skills';

  @override
  String get manualTagPracticedSkills => 'Tag Practiced Skills';

  @override
  String get manualChangeGradeTooltip => 'Change Grade / View Rubric';

  @override
  String get manualRemoveSkillTooltip => 'Remove Skill';

  @override
  String get manualSelectMastery => 'Select Level of Mastery:';

  @override
  String get manualFallbackLevel1 => 'Requires direct intervention / guidance';

  @override
  String get manualFallbackLevel2 =>
      'Executes safely with occasional verbal cues';

  @override
  String get manualFallbackLevel3 => 'Flawless execution without reminders';

  @override
  String get logbookLogPastTooltip => 'Add Drive';

  @override
  String get logbookExportTooltip => 'Export, Backup & Merge';

  @override
  String logbookMergedSummary(int added, int updated, int evals) {
    return 'Merged $added new drives, $updated updated, $evals skill ratings!';
  }

  @override
  String get logbookNoLogsExport => 'No drive logs to export.';

  @override
  String get logbookMenuPdf => 'Printable driving log (PDF)';

  @override
  String get logbookMenuBackup => 'Back up (.shotgun)';

  @override
  String get logbookMenuRestore => 'Restore or merge backup';

  @override
  String get logbookEmptyTitle => 'Your logbook is empty';

  @override
  String get logbookEmptySubtitle =>
      'Completed drives and manual entries will appear here, ready to merge or print for the DMV.';

  @override
  String get logbookMetricDrives => 'DRIVES';

  @override
  String get logbookMetricDay => 'DAY';

  @override
  String get logbookMetricNight => 'NIGHT';

  @override
  String logbookSupPrefix(String name) {
    return 'Sup: $name';
  }

  @override
  String detailTitle(int number) {
    return 'Drive #$number Details';
  }

  @override
  String get detailTotalTime => 'Total Time';

  @override
  String get detailDayTime => 'Day Time';

  @override
  String get detailNightTime => 'Night Time';

  @override
  String get detailDriveConditions => 'Drive Conditions';

  @override
  String get detailRoadTypes => 'Road Types';

  @override
  String get detailNotesObservations => 'Notes & Observations';

  @override
  String get detailSkillsScored => 'Skills Scored';

  @override
  String get detailNoSkillsScored =>
      'No specific curriculum tasks were scored during this drive session.';

  @override
  String get detailGeneralSkills => 'General Driving Skills';

  @override
  String get detailEditThisLog => 'Edit This Drive Log';

  @override
  String get coachFullTitle => 'Curriculum & Skill Mastery';

  @override
  String get coachTabRoadmap => 'Roadmap';

  @override
  String get coachTabSkills => 'Skills';

  @override
  String get coachTabParentGuide => 'Parent Guide';

  @override
  String get coachCurriculumPhases => 'Curriculum Phases';

  @override
  String get coachOverallMastery => 'Overall Curriculum Mastery';

  @override
  String coachMicroSkillsMastered(int mastered, int total) {
    return '$mastered of $total micro-skills mastered (Level 3)';
  }

  @override
  String get coachPhasesSummary => '6 Phases • 21 Lessons • Rubric Evaluated';

  @override
  String get coachBadgesTitle => 'Phase Milestone Badges';

  @override
  String coachBadgesUnlockedCount(int earned) {
    return '$earned/6 Unlocked';
  }

  @override
  String get coachBadgeUnlocked => 'UNLOCKED';

  @override
  String coachBadgeDonePercent(int percent) {
    return '$percent% Done';
  }

  @override
  String coachPhaseTitle(int number, String title) {
    return 'Phase $number: $title';
  }

  @override
  String coachPhaseTargetHours(int min, int max, String environment) {
    return '$min–$max hrs • $environment';
  }

  @override
  String coachTasksMastered(int mastered, int total) {
    return '$mastered/$total tasks mastered';
  }

  @override
  String coachPracticedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Practiced $count times',
      one: 'Practiced 1 time',
    );
    return '$_temp0';
  }

  @override
  String get coachManualSetRating => 'Manually Set / Update Rating:';

  @override
  String get coachAttributionsTitle => 'Curriculum & Framework Attributions';

  @override
  String get coachAttributionsIntro =>
      'This structured curriculum is adapted from public domain teen driver education frameworks and standards, including:';

  @override
  String get coachStatMastered => 'Mastered';

  @override
  String get coachStatRemaining => 'Remaining';

  @override
  String get coachCatNeedsHelp => 'Needs Help (Level 1)';

  @override
  String get coachCatProficient => 'Proficient (Level 2)';

  @override
  String get coachCatMastered => 'Mastered (Level 3)';

  @override
  String get coachCatUpcoming => 'Upcoming / Untested Skills';

  @override
  String coachPhaseLessonRef(int phase, String lesson) {
    return 'Phase $phase • Lesson $lesson';
  }

  @override
  String coachStateRequirementsTitle(String stateName, String stateCode) {
    return '$stateName ($stateCode) Requirements';
  }

  @override
  String coachTotalHrsTotal(int hours) {
    return '$hours hrs total';
  }

  @override
  String get coachNoRequiredHours => 'No required hours';

  @override
  String coachNightHrsShort(int hours) {
    return '$hours night';
  }

  @override
  String coachRecNightHrsShort(int hours) {
    return 'Rec. $hours+ night';
  }

  @override
  String get coachTotalRequiredLabel => 'Total Required';

  @override
  String get coachNightRequiredLabel => 'Night Required';

  @override
  String coachRecNightHrsFull(int hours) {
    return 'Rec. $hours+ hrs';
  }

  @override
  String get coachParentClassRequired =>
      '• Parent / guardian orientation class required in this state.';

  @override
  String get coachWeatherRequired =>
      '• Inclement weather practice required in this state.';

  @override
  String coachOfficialDmvButton(String stateName) {
    return 'Official $stateName DMV/RMV (.gov)';
  }

  @override
  String coachRulesLastVerified(String date) {
    return 'Rules last verified: $date';
  }

  @override
  String get coachReportError => 'Report an error';

  @override
  String get coachPlaybookHeader => 'PASSENGER-SEAT COACHING PLAYBOOK';

  @override
  String get coachTip1Title => 'Use \"Action + Location\" Directions';

  @override
  String get coachTip1Body =>
      'Give directions early and specifically: say \"At the next stop sign, turn right\" instead of \"Turn right up here!\"';

  @override
  String get coachTip2Title => 'Agree on an Emergency Stop Word';

  @override
  String get coachTip2Body =>
      'Before pulling out, agree on one non-negotiable stop word (e.g. \"FREEZE\" or \"STOP NOW\"). If you say it, the driver brakes immediately with zero debate.';

  @override
  String get coachTip3Title => 'Debrief Parked — Don\'t Lecture in Traffic';

  @override
  String get coachTip3Body =>
      'While moving, keep feedback calm, short, and actionable. Save detailed reviews and rubric scoring for once the car is safely in Park.';

  @override
  String get coachTip4Title => 'Build 12–15 Second Visual Lead Time';

  @override
  String get coachTip4Body =>
      'Ask your learner to call out hazards 1–2 blocks ahead (brake lights, opening doors, pedestrians, stale green lights) so they stop staring at the hood.';

  @override
  String coachDisclaimer(String publisher) {
    return 'Independent coaching aid by $publisher. Not affiliated with any state RMV or DMV. Always confirm current rules with your state\'s official .gov site.';
  }

  @override
  String get coachRoadTestTitle => 'Road Test Day Checklist';

  @override
  String get coachRoadTestSubtitle =>
      'Documents, vehicle check & common fail points';

  @override
  String get coachRoadTestBringHeading => 'What to bring';

  @override
  String get coachRoadTestBring1 =>
      'Valid learner\'s permit and required ID / application forms.';

  @override
  String get coachRoadTestBring2 =>
      'Signed printable driving log (export PDF from Logbook or Settings).';

  @override
  String get coachRoadTestBring3 =>
      'Licensed sponsor (21+ with 1+ year licensed) and their license.';

  @override
  String get coachRoadTestBring4 =>
      'Current vehicle registration and proof of insurance.';

  @override
  String get coachRoadTestVehicleHeading =>
      'Vehicle check (examiners inspect before starting)';

  @override
  String get coachRoadTestVehicle1 =>
      'Brake lights, turn signals, headlights, horn, and wipers all work.';

  @override
  String get coachRoadTestVehicle2 =>
      'Valid inspection sticker, no cracked windshield blocking view, and safe tire tread.';

  @override
  String get coachRoadTestVehicle3 =>
      'Center-accessible emergency / parking brake (required in states like MA).';

  @override
  String get coachRoadTestVehicle4 =>
      'Clean passenger seat and dashboard free of warning lights.';

  @override
  String get coachRoadTestFailHeading => 'Common automatic fail mistakes';

  @override
  String get coachRoadTestFail1 =>
      'Rolling through a stop sign instead of coming to a full, dead stop.';

  @override
  String get coachRoadTestFail2 =>
      'Skipping shoulder / blind-spot checks on lane changes, merges, or pulling out.';

  @override
  String get coachRoadTestFail3 =>
      'Failing to yield to pedestrians in crosswalks or oncoming traffic on left turns.';

  @override
  String get coachRoadTestFail4 =>
      'Speeding in a school or residential zone, or hitting a curb during parking.';

  @override
  String get settingsSectionProfile => 'Profile';

  @override
  String get settingsSectionDrivingGoals => 'Driving & goals';

  @override
  String get settingsSectionBackupExport => 'Backup & export';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get settingsSectionDangerZone => 'Danger zone';

  @override
  String get settingsYouSupervisor => 'You (supervisor)';

  @override
  String get settingsLearner => 'Learner';

  @override
  String get settingsRenameLearner => 'Rename learner';

  @override
  String get settingsAddAnotherLearner => 'Add another learner';

  @override
  String get settingsDeleteLearnerMenu => 'Delete learner';

  @override
  String get settingsSwitchLearner => 'Switch learner';

  @override
  String get settingsState => 'State';

  @override
  String get settingsPermitIssueDate => 'Permit issue date';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSpanish => 'Español';

  @override
  String get settingsLanguagePortuguese => 'Português (Brasil)';

  @override
  String get settingsLanguageFrench => 'Français';

  @override
  String get settingsTargetHours => 'Target hours';

  @override
  String get settingsNightStarts => 'Night driving starts';

  @override
  String get settingsNightEnds => 'Night driving ends';

  @override
  String get settingsNightWindowHelper =>
      'Uses your device clock (zero GPS) to auto-split Day vs. Night minutes from each drive\'s start & stop times.';

  @override
  String get settingsPreDriveChecklist => 'Pre-drive checklist';

  @override
  String get settingsBackupSubtitle => 'Drives, skills and badges';

  @override
  String settingsStateDmv(String stateName) {
    return '$stateName DMV/RMV';
  }

  @override
  String get settingsWebsiteGuide => 'Website & user guide';

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsCurriculumSources => 'Curriculum sources';

  @override
  String get settingsVersion => 'Version';

  @override
  String settingsIndependentDisclaimer(String publisher) {
    return 'Independent app by $publisher. Not affiliated with any state RMV or DMV.';
  }

  @override
  String get settingsWipeAllData => 'Wipe all app data';

  @override
  String get settingsEditTargetHoursTitle => 'Edit Target Hours';

  @override
  String get settingsTotalSupervisedHours => 'Total Supervised Hours';

  @override
  String get settingsNightDrivingHours => 'Night Driving Hours';

  @override
  String get settingsEditLearnerNameTitle => 'Edit Learner Name';

  @override
  String get settingsAddNewLearnerTitle => 'Add New Learner';

  @override
  String get settingsAddNewLearnerHint => 'e.g., Sarah';

  @override
  String get settingsDeleteLearnerTitle => 'Delete Learner?';

  @override
  String settingsDeleteLearnerBody(String name) {
    return 'Are you sure you want to delete \"$name\" and all their associated driving logs?';
  }

  @override
  String get settingsThisLearner => 'this learner';

  @override
  String get settingsWipeDialogTitle => 'Wipe all app data?';

  @override
  String get settingsWipeDialogBody =>
      'This permanently deletes all learners, driving logs, and skill progress on this device. This cannot be undone.';

  @override
  String get settingsWipeConfirmLabel => 'Type DELETE to confirm';

  @override
  String get settingsWipeConfirmKeyword => 'DELETE';

  @override
  String get settingsWipeButton => 'Wipe data';

  @override
  String get settingsNoLearnerBackup =>
      'No learner profile available to back up.';

  @override
  String get settingsSelectLearnerFirst =>
      'Please select or create a learner profile first.';

  @override
  String settingsMergedBackup(int added, int updated, int evals) {
    return 'Merged backup: $added new drives, $updated updated, $evals skill ratings!';
  }

  @override
  String get settingsYourNameTitle => 'Your name';

  @override
  String get settingsNameLabel => 'Name';

  @override
  String get settingsNameHint => 'e.g., Mom, Dad, or full name';

  @override
  String get settingsInitialsLabel => 'Initials (for the PDF log)';

  @override
  String get settingsInitialsHint => 'e.g., JS';

  @override
  String get settingsNoLogsPdf => 'No drive logs available to export.';

  @override
  String get settingsSearchStateHint => 'Search state or code (e.g. MA)';

  @override
  String get settingsNoMatchingStates => 'No matching states';

  @override
  String get goalReachedBadge => 'GOAL REACHED';

  @override
  String get goalReachedTitle => 'All required hours logged';

  @override
  String goalReachedBodyWithNight(
    String learnerName,
    int totalHours,
    int nightHours,
    String stateName,
  ) {
    return '$learnerName has logged the $totalHours hours (including $nightHours night hours) required for $stateName. Take a moment to celebrate this milestone together.';
  }

  @override
  String goalReachedBodyNoNight(
    String learnerName,
    int totalHours,
    String stateName,
  ) {
    return '$learnerName has logged the $totalHours supervised hours required for $stateName. Take a moment to celebrate this milestone together.';
  }

  @override
  String get goalReachedTotalLabel => 'Total hours';

  @override
  String get goalReachedNightLabel => 'Night hours';

  @override
  String get goalReachedDrivesLabel => 'Drives logged';

  @override
  String get goalReachedExportPdf => 'Export Official PDF Log';

  @override
  String get homeHoursCompleteReady => 'Required hours complete · Export PDF';

  @override
  String homeTotalMetNightRemaining(String hours) {
    return 'Total hours met · $hours night hrs left';
  }

  @override
  String roadmapNightRemainingLower(String hours) {
    return '$hours night hrs left';
  }

  @override
  String get pdfExportDialogTitle => 'Export Printable Driving Log';

  @override
  String get pdfExportLearnerNameLabel => 'Learner Full Name';

  @override
  String get pdfExportLearnerNameHelper =>
      'Confirm this matches the name on the learner\'s permit.';

  @override
  String get pdfExportIncludeInitialsTitle => 'Blank Initials column';

  @override
  String pdfExportInitialsStateRequired(String stateName) {
    return 'On by default for $stateName (per-drive initials/signature).';
  }

  @override
  String pdfExportInitialsStateOptional(String stateName) {
    return 'Optional — not required per drive in $stateName.';
  }

  @override
  String get pdfExportEditReminder =>
      'Need to fix a date, duration, or condition? You can edit individual drive sessions in the Logbook before exporting.';

  @override
  String get pdfExportConfirmButton => 'Export PDF';

  @override
  String get pdfExportPermitDateLabel => 'Permit Issue Date (Optional)';

  @override
  String get pdfExportPermitDateBlankHint =>
      'Leave blank to write in after printing';

  @override
  String get pdfExportClearDateTooltip => 'Clear date';

  @override
  String get activeDriveNotifChannelName => 'Active Drive Timer';

  @override
  String get activeDriveNotifChannelDesc =>
      'Shows a live timer in the status bar and lock screen when you leave the app during an active drive.';

  @override
  String get activeDriveNotifRunningTitle => 'Active Drive';

  @override
  String activeDriveNotifRunningBody(String appName) {
    return 'Drive timer running — tap to return to $appName';
  }

  @override
  String get activeDriveNotifPausedTitle => 'Drive Paused';

  @override
  String activeDriveNotifPausedBody(String time, String appName) {
    return 'Paused at $time — tap to return to $appName';
  }
}
