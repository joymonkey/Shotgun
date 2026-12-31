// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String appTitle(String appName) {
    return '$appName';
  }

  @override
  String get navDashboard => 'Accueil';

  @override
  String get navLogbook => 'Carnet';

  @override
  String get navCoach => 'Guide';

  @override
  String get navSettings => 'Réglages';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonSkip => 'Passer';

  @override
  String get commonStop => 'Arrêter';

  @override
  String get commonNotSet => 'Non défini';

  @override
  String get commonNotRecorded => 'Non renseigné';

  @override
  String get commonNotSpecified => 'Non précisé';

  @override
  String get commonNone => 'Aucun';

  @override
  String get commonActive => 'Active';

  @override
  String get commonSkills => 'Compétences';

  @override
  String get commonSupervisor => 'Accompagnateur';

  @override
  String get weatherClear => 'Clair / Sec';

  @override
  String get weatherRainLight => 'Pluie légère / Chaussée humide';

  @override
  String get weatherRainHeavy => 'Forte pluie / Averse';

  @override
  String get weatherSnowIce => 'Neige / Verglas / Gadoue';

  @override
  String get weatherFog => 'Brouillard / Faible visibilité';

  @override
  String get weatherWind => 'Vent fort';

  @override
  String get roadParkingLot => 'Stationnement';

  @override
  String get roadResidential => 'Résidentiel';

  @override
  String get roadUrban => 'Urbain / Multivoies';

  @override
  String get roadRural => 'Rural / Campagne';

  @override
  String get roadHighway => 'Autoroute / Voie rapide';

  @override
  String get vehicleSedan => 'Berline';

  @override
  String get vehicleHatchback => 'Compacte';

  @override
  String get vehicleSuv => 'VUS / SUV';

  @override
  String get vehiclePickup => 'Pick-up';

  @override
  String get vehicleWagon => 'Break';

  @override
  String get vehicleCoupe => 'Coupé';

  @override
  String get vehicleMinivan => 'Monospace';

  @override
  String get ratingNeedsHelp => 'À travailler';

  @override
  String get ratingProficient => 'Acquis';

  @override
  String get ratingIndependent => 'Autonome';

  @override
  String get ratingIndependentMastered => 'Autonome / Maîtrisé';

  @override
  String get ratingNotGraded => 'Non évalué';

  @override
  String get onboardingTagline =>
      '100 % Hors ligne  •  Zéro GPS  •  Sans compte';

  @override
  String get onboardingStep1 => '1. Profil et État';

  @override
  String get onboardingStep2 => '2. Fonctionnement';

  @override
  String get onboardingLearnerNameLabel => 'Nom de l\'apprenti';

  @override
  String get onboardingLearnerNameHint => 'ex. : Alex';

  @override
  String get onboardingLearnerNameError => 'Entrez le nom de l\'apprenti';

  @override
  String get onboardingSupervisorNameLabel => 'Votre nom (accompagnateur)';

  @override
  String get onboardingSupervisorNameHint => 'ex. : Maman, Papa ou nom complet';

  @override
  String get onboardingSupervisorNameError =>
      'Entrez le nom de l\'accompagnateur';

  @override
  String get onboardingStateRulesLabel => 'Règles de permis de l\'État';

  @override
  String onboardingStateRequirementsHeader(String stateName) {
    return 'EXIGENCES — $stateName';
  }

  @override
  String onboardingTotalHours(String value) {
    return 'Total : $value';
  }

  @override
  String onboardingNightHours(String value) {
    return 'Nuit : $value';
  }

  @override
  String onboardingHoursCount(int hours) {
    return '$hours h';
  }

  @override
  String get onboardingNoMin => 'Aucun min.';

  @override
  String get onboardingRecommended => 'Recommandé';

  @override
  String get onboardingPermitDateLabel =>
      'Date du permis d\'apprenti (facultatif)';

  @override
  String get onboardingPermitDateHint =>
      'Appuyez pour suivre la période de 6 mois';

  @override
  String get onboardingNextButton => 'Suivant : Fonctionnement';

  @override
  String onboardingGuideTitle(String appName) {
    return 'Comment fonctionne $appName';
  }

  @override
  String get onboardingGuideSubtitle =>
      'Un aperçu rapide avant votre première séance supervisée.';

  @override
  String get onboardingCardHoursTitle => 'Suivre les heures supervisées';

  @override
  String get onboardingCardHoursBody =>
      'Chronométrez les sorties en privé et hors ligne, puis exportez un carnet imprimable lorsque l\'apprenti est prêt pour l\'examen pratique.';

  @override
  String get onboardingCardCurriculumTitle => 'Phases, leçons et tâches';

  @override
  String get onboardingCardCurriculumBody =>
      'Progressez au rythme de l\'apprenti à travers 6 phases structurées découpées en leçons ciblées et tâches simples à évaluer en direct.';

  @override
  String get onboardingCardCuesTitle => 'Conseils de l\'accompagnateur';

  @override
  String get onboardingCardCuesBody =>
      'De courts rappels côté passager vous indiquent sur quoi vous concentrer pendant la conduite : restez calme et faites le bilan une fois stationné.';

  @override
  String get onboardingTrackerTitle => 'Votre piste de progression';

  @override
  String get onboardingTrackerSubtitle =>
      'Choisissez la silhouette et la couleur du véhicule qui avance vers l\'examen pratique au fil de vos heures.';

  @override
  String get onboardingVehicleStyle => 'TYPE DE VÉHICULE';

  @override
  String get onboardingPaintColor => 'COULEUR';

  @override
  String onboardingDisclaimer(String appName, String publisher) {
    return '$appName est un carnet de pratique et un outil d\'accompagnement proposé par $publisher : ce n\'est pas un support d\'enseignement principal ni un substitut à des cours de conduite professionnels, et il n\'est affilié à aucun RMV/DMV d\'État. Vérifiez toujours les exigences en vigueur de votre État.';
  }

  @override
  String get onboardingLetsDrive => 'En route !';

  @override
  String get homeStartDrive => 'DÉMARRER';

  @override
  String get homeResumeDrive => 'REPRENDRE';

  @override
  String get homeLogPast => 'Ajouter';

  @override
  String get homeRecentDrives => 'SÉANCES RÉCENTES';

  @override
  String get homeOpenLogbook => 'Ouvrir le carnet';

  @override
  String homeViewAll(int count) {
    return 'Tout voir ($count)';
  }

  @override
  String get homeDrivePaused => 'SÉANCE EN PAUSE';

  @override
  String get homeActiveDriveRunning => 'SÉANCE EN COURS';

  @override
  String homeElapsedTapToOpen(String time) {
    return '$time écoulées — appuyer pour ouvrir';
  }

  @override
  String get homeSupervisedHours => 'HEURES SUPERVISÉES';

  @override
  String homeOfTotalHrs(int hours) {
    return '/ $hours h';
  }

  @override
  String get homeHrsLogged => 'h enregistrées';

  @override
  String get homeNightLabel => 'Nuit';

  @override
  String homeSkillsCount(int earned) {
    return 'Compétences ($earned/6)';
  }

  @override
  String homeTestEligible(String date) {
    return 'Admissible le $date';
  }

  @override
  String get homePermitHoldComplete => 'Délai du permis atteint';

  @override
  String homeHrsPerWeek(String rate) {
    return '$rate h/sem';
  }

  @override
  String homeEstDate(String date) {
    return ' · est. $date';
  }

  @override
  String homePracticeTodayPhase(int number) {
    return 'PRATIQUE DU JOUR • PHASE $number';
  }

  @override
  String homeLessonTitle(String number, String title) {
    return 'Leçon $number : $title';
  }

  @override
  String homeFocusPrefix(String tasks) {
    return 'Priorité : $tasks';
  }

  @override
  String get homeNoDrivesTitle => 'Aucune séance enregistrée';

  @override
  String get homeNoDrivesSubtitle =>
      'Appuyez sur DÉMARRER depuis le siège passager pour chronométrer une sortie et suivre les conseils en direct.';

  @override
  String get homeDriveBadgeLabel => 'SORTIE';

  @override
  String homeDayMinutes(int minutes) {
    return 'Jour ${minutes}m';
  }

  @override
  String homeNightMinutes(int minutes) {
    return 'Nuit ${minutes}m';
  }

  @override
  String homeDayHours(String hours) {
    return 'Jour ${hours}h';
  }

  @override
  String homeNightHours(String hours) {
    return 'Nuit ${hours}h';
  }

  @override
  String plateStateLearner(String stateName) {
    return 'Apprenti — $stateName';
  }

  @override
  String get plateHoldMet => '6 mois atteints';

  @override
  String plateDaysToRoadTest(int days) {
    return '${days}j avant examen';
  }

  @override
  String get plateCustomizeVehicleTooltip => 'Personnaliser le véhicule';

  @override
  String get vehicleGarageTitle => 'Personnaliser votre véhicule';

  @override
  String get vehicleGarageSubtitle =>
      'Choisissez la silhouette et la couleur pour votre piste de progression.';

  @override
  String get vehicleGarageSave => 'Enregistrer le véhicule';

  @override
  String get highwayRoadTop => 'EXAMEN';

  @override
  String get highwayRoadBottom => 'ROUTE';

  @override
  String get checklistTitle => 'Vérification avant départ';

  @override
  String get checklistItemSeat => 'Siège et volant réglés';

  @override
  String get checklistItemMirrors =>
      'Rétroviseurs réglés (intérieur et latéraux)';

  @override
  String get checklistItemSeatbelts => 'Ceintures attachées';

  @override
  String get checklistItemLights =>
      'Phares, essuie-glaces et ventilation prêts';

  @override
  String get checklistItemPhone => 'Téléphone de l\'apprenti rangé';

  @override
  String get checklistDontShow =>
      'Ne plus afficher avant les sorties (réactivable dans Réglages)';

  @override
  String get checklistStartTimer => 'LANCER LE CHRONO';

  @override
  String get roadmapCardTitle => 'Parcours vers le permis complet';

  @override
  String roadmapStepProgress(int current, int total, String title) {
    return 'Étape $current sur $total : $title';
  }

  @override
  String roadmapHoursOf(int logged, int required) {
    return '$logged sur $required h';
  }

  @override
  String roadmapTestEligibleLower(String date) {
    return 'admissible le $date';
  }

  @override
  String get roadmapPermitHoldCompleteLower => 'délai du permis atteint';

  @override
  String roadmapGeneralOutline(String stateName) {
    return 'Aperçu général. Vérifiez les règles de $stateName pour les détails.';
  }

  @override
  String get activeDriveTitle => 'Séance en cours';

  @override
  String get activeDriveShortSessionTitle => 'Séance courte';

  @override
  String get activeDriveShortSessionBody =>
      'Cette séance a duré moins de 5 minutes. Voulez-vous enregistrer ce temps ou l\'ignorer ?';

  @override
  String get activeDriveLogTime => 'Enregistrer le temps';

  @override
  String get activeDriveContinue => 'Poursuivre la séance';

  @override
  String get activeDriveDisregard => 'Ignorer la séance';

  @override
  String get activeDriveStopTitle => 'Arrêter la séance ?';

  @override
  String get activeDriveStopBody =>
      'Voulez-vous arrêter le chronomètre et résumer cette séance ?';

  @override
  String get activeDriveCurriculumTitle => 'Programme de conduite';

  @override
  String activeDriveTaskCount(int count) {
    return '$count tâches';
  }

  @override
  String get activeDriveKeepAwakeOn => 'Écran toujours allumé : OUI';

  @override
  String get activeDriveKeepAwakeOff => 'Écran toujours allumé : NON';

  @override
  String get activeDriveKeepAwakeEnabledMsg =>
      'L\'écran restera allumé pendant cette séance.';

  @override
  String get activeDriveKeepAwakeDisabledMsg =>
      'Mise en veille de l\'écran rétablie.';

  @override
  String get activeDriveBrowseCurriculumTooltip => 'Parcourir le programme';

  @override
  String get activeDriveBrowseAllButton => 'Voir les 6 phases et leçons';

  @override
  String get activeDriveTimeLabel => 'TEMPS DE CONDUITE';

  @override
  String get activeDriveDayBadge => 'JOUR';

  @override
  String get activeDriveNightBadge => 'NUIT';

  @override
  String get activeDrivePaused => 'EN PAUSE';

  @override
  String get activeDriveResume => 'REPRENDRE';

  @override
  String get activeDrivePause => 'PAUSE';

  @override
  String get activeDriveStopButton => 'TERMINER';

  @override
  String activeDrivePhaseHeader(int number, String title) {
    return 'PHASE $number : $title';
  }

  @override
  String get activeDriveCoachingCueHeader => 'CONSEIL ACCOMPAGNATEUR';

  @override
  String activeDriveTasksForLesson(String number) {
    return 'Tâches — Leçon $number';
  }

  @override
  String activeDriveTasksMarked(int marked, int total) {
    return '$marked/$total évaluées';
  }

  @override
  String get activeDriveViewRubricTooltip => 'Voir les détails et critères';

  @override
  String get activeDriveEvaluationRubric => 'Grille d\'évaluation :';

  @override
  String get summaryTitle => 'Résumé de la séance';

  @override
  String summaryTotalTimeMinutes(int minutes) {
    return 'Durée totale : $minutes minutes';
  }

  @override
  String get summaryTimeSplit => 'Répartition du temps (modifiable)';

  @override
  String get summaryTimeSplitHelper =>
      'Calculée selon les heures de début et de fin avec la plage nocturne des Réglages (sans GPS).';

  @override
  String get summaryDayMinutes => 'Minutes de jour';

  @override
  String get summaryNightMinutes => 'Minutes de nuit';

  @override
  String summaryActualDriveMinutes(int minutes) {
    return 'Conduite réelle : $minutes min';
  }

  @override
  String get summaryActualDriveUnderOneMin => 'Conduite réelle : < 1 min';

  @override
  String summaryLoggedHours(String hours) {
    return 'Enregistré : $hours h';
  }

  @override
  String get summaryDayHours => 'Heures de jour';

  @override
  String get summaryNightHours => 'Heures de nuit';

  @override
  String get summaryLocationLabel => 'Lieu';

  @override
  String get summaryLocationHint => 'ex. : Autoroute, Stationnement';

  @override
  String get summaryRoadEnvironments => 'Types de routes pratiqués';

  @override
  String get summarySupervisingDriver => 'Accompagnateur';

  @override
  String get summaryWeather => 'Météo';

  @override
  String get summaryNotesLabel => 'Notes';

  @override
  String get summaryNotesHint => 'Qu\'avez-vous pratiqué ?';

  @override
  String get summarySaveButton => 'Enregistrer la séance';

  @override
  String get summaryDiscardButton => 'Supprimer la séance';

  @override
  String get summarySkillsPracticedGraded => 'Compétences pratiquées et notées';

  @override
  String get summaryTagSkills => 'Noter des compétences';

  @override
  String get summaryEditSkills => 'Modifier';

  @override
  String get summaryNoSkillsTagged =>
      'Aucune compétence associée à cette séance.\nAppuyez sur « + Noter des compétences » ci-dessus pour suivre les progrès.';

  @override
  String get summarySelectPracticedSkills =>
      'Sélectionner les compétences pratiquées';

  @override
  String summaryLessonNumber(String number) {
    return 'Leçon $number';
  }

  @override
  String get summaryErrorNoActiveLearner => 'Erreur : Aucun apprenti actif.';

  @override
  String get summaryBadgeUnlockedTitle => 'Badge débloqué !';

  @override
  String get summaryAwesome => 'Super !';

  @override
  String get manualEditLogTitle => 'Modifier l\'entrée';

  @override
  String get manualAddHoursTitle => 'Ajouter des heures passées';

  @override
  String get manualDeleteLogTooltip => 'Supprimer l\'entrée';

  @override
  String get manualDeleteEntryTitle => 'Supprimer l\'entrée ?';

  @override
  String get manualDeleteEntryBody =>
      'Voulez-vous vraiment supprimer cette séance ? Cette action est irréversible.';

  @override
  String get manualEnterDurationError =>
      'Veuillez indiquer une durée de conduite.';

  @override
  String get manualManuallyAddedNote => 'Ajouté manuellement';

  @override
  String get manualDateLabel => 'Date';

  @override
  String get manualStartTimeLabel => 'Heure de début';

  @override
  String get manualDurationLabel => 'Durée (minutes)';

  @override
  String get manualDurationHoursLabel => 'Durée (heures)';

  @override
  String manualLegacyRoundedNote(int minutes, String hours) {
    return 'Enregistré à l\'origine sur $minutes min — arrondi à ${hours}h';
  }

  @override
  String quarterHourTotalLabel(String hours) {
    return 'Total : $hours h';
  }

  @override
  String get manualSkillsPracticed => 'Compétences pratiquées';

  @override
  String get manualAddTagSkills => 'Ajouter des compétences';

  @override
  String get manualTagPracticedSkills => 'Associer des compétences';

  @override
  String get manualChangeGradeTooltip => 'Modifier la note / Voir la grille';

  @override
  String get manualRemoveSkillTooltip => 'Retirer la compétence';

  @override
  String get manualSelectMastery => 'Sélectionnez le niveau de maîtrise :';

  @override
  String get manualFallbackLevel1 =>
      'Nécessite une intervention ou aide directe';

  @override
  String get manualFallbackLevel2 =>
      'Exécute en sécurité avec quelques rappels';

  @override
  String get manualFallbackLevel3 => 'Exécution fluide sans aucun rappel';

  @override
  String get logbookLogPastTooltip => 'Ajouter une séance';

  @override
  String get logbookExportTooltip => 'Exporter, sauvegarder et fusionner';

  @override
  String logbookMergedSummary(int added, int updated, int evals) {
    return 'Fusionné : $added nouvelles séances, $updated mises à jour, $evals évaluations !';
  }

  @override
  String get logbookNoLogsExport => 'Aucune séance à exporter.';

  @override
  String get logbookMenuPdf => 'Carnet imprimable (PDF en anglais)';

  @override
  String get logbookMenuBackup => 'Sauvegarder (.shotgun)';

  @override
  String get logbookMenuRestore => 'Restaurer ou fusionner une sauvegarde';

  @override
  String get logbookEmptyTitle => 'Votre carnet est vide';

  @override
  String get logbookEmptySubtitle =>
      'Les séances terminées et manuelles apparaîtront ici, prêtes à être fusionnées ou imprimées pour le DMV.';

  @override
  String get logbookMetricDrives => 'SÉANCES';

  @override
  String get logbookMetricDay => 'JOUR';

  @override
  String get logbookMetricNight => 'NUIT';

  @override
  String logbookSupPrefix(String name) {
    return 'Acc. : $name';
  }

  @override
  String detailTitle(int number) {
    return 'Détails de la sortie #$number';
  }

  @override
  String get detailTotalTime => 'Durée totale';

  @override
  String get detailDayTime => 'Temps de jour';

  @override
  String get detailNightTime => 'Temps de nuit';

  @override
  String get detailDriveConditions => 'Conditions de conduite';

  @override
  String get detailRoadTypes => 'Types de routes';

  @override
  String get detailNotesObservations => 'Notes et observations';

  @override
  String get detailSkillsScored => 'Compétences évaluées';

  @override
  String get detailNoSkillsScored =>
      'Aucune tâche du programme n\'a été évaluée lors de cette séance.';

  @override
  String get detailGeneralSkills => 'Compétences générales de conduite';

  @override
  String get detailEditThisLog => 'Modifier cette séance';

  @override
  String get coachFullTitle => 'Programme et maîtrise';

  @override
  String get coachTabRoadmap => 'Parcours';

  @override
  String get coachTabSkills => 'Compétences';

  @override
  String get coachTabParentGuide => 'Guide parents';

  @override
  String get coachCurriculumPhases => 'Phases du programme';

  @override
  String get coachOverallMastery => 'Maîtrise globale du programme';

  @override
  String coachMicroSkillsMastered(int mastered, int total) {
    return '$mastered sur $total compétences maîtrisées (Niveau 3)';
  }

  @override
  String get coachPhasesSummary =>
      '6 phases • 21 leçons • Évaluation par grille';

  @override
  String get coachBadgesTitle => 'Badges d\'étape';

  @override
  String coachBadgesUnlockedCount(int earned) {
    return '$earned/6 débloqués';
  }

  @override
  String get coachBadgeUnlocked => 'DÉBLOQUÉ';

  @override
  String coachBadgeDonePercent(int percent) {
    return '$percent % fait';
  }

  @override
  String coachPhaseTitle(int number, String title) {
    return 'Phase $number : $title';
  }

  @override
  String coachPhaseTargetHours(int min, int max, String environment) {
    return '$min–$max h • $environment';
  }

  @override
  String coachTasksMastered(int mastered, int total) {
    return '$mastered/$total tâches maîtrisées';
  }

  @override
  String coachPracticedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pratiquée $count fois',
      one: 'Pratiquée 1 fois',
    );
    return '$_temp0';
  }

  @override
  String get coachManualSetRating => 'Définir ou modifier la note :';

  @override
  String get coachAttributionsTitle => 'Sources du programme';

  @override
  String get coachAttributionsIntro =>
      'Ce programme structuré s\'appuie sur des référentiels publics d\'éducation routière pour jeunes conducteurs, notamment :';

  @override
  String get coachStatMastered => 'Maîtrisées';

  @override
  String get coachStatRemaining => 'Restantes';

  @override
  String get coachCatNeedsHelp => 'À travailler (Niveau 1)';

  @override
  String get coachCatProficient => 'Acquis (Niveau 2)';

  @override
  String get coachCatMastered => 'Maîtrisées (Niveau 3)';

  @override
  String get coachCatUpcoming => 'À venir / Non évaluées';

  @override
  String coachPhaseLessonRef(int phase, String lesson) {
    return 'Phase $phase • Leçon $lesson';
  }

  @override
  String coachStateRequirementsTitle(String stateName, String stateCode) {
    return 'Exigences — $stateName ($stateCode)';
  }

  @override
  String coachTotalHrsTotal(int hours) {
    return '$hours h au total';
  }

  @override
  String get coachNoRequiredHours => 'Aucune heure imposée';

  @override
  String coachNightHrsShort(int hours) {
    return '$hours h nuit';
  }

  @override
  String coachRecNightHrsShort(int hours) {
    return 'Rec. $hours+ nuit';
  }

  @override
  String get coachTotalRequiredLabel => 'Total requis';

  @override
  String get coachNightRequiredLabel => 'Nuit requise';

  @override
  String coachRecNightHrsFull(int hours) {
    return 'Rec. $hours+ h';
  }

  @override
  String get coachParentClassRequired =>
      '• Séance d\'orientation obligatoire pour les parents ou tuteurs dans cet État.';

  @override
  String get coachWeatherRequired =>
      '• Pratique par mauvais temps requise dans cet État.';

  @override
  String coachOfficialDmvButton(String stateName) {
    return 'Site officiel du DMV/RMV — $stateName (.gov)';
  }

  @override
  String coachRulesLastVerified(String date) {
    return 'Règles vérifiées : $date';
  }

  @override
  String get coachReportError => 'Signaler une erreur';

  @override
  String get coachPlaybookHeader => 'GUIDE DU SIÈGE PASSAGER';

  @override
  String get coachTip1Title => 'Utilisez le format « Action + Lieu »';

  @override
  String get coachTip1Body =>
      'Donnez les instructions tôt et clairement : dites « Au prochain arrêt, tourne à droite » plutôt que « Tourne ici ! »';

  @override
  String get coachTip2Title => 'Convenez d\'un mot d\'arrêt d\'urgence';

  @override
  String get coachTip2Body =>
      'Avant de partir, choisissez un mot non négociable (ex. : « STOP » ou « FREINE »). Dès qu\'il est prononcé, le conducteur freine immédiatement sans discuter.';

  @override
  String get coachTip3Title =>
      'Débriefez à l\'arrêt — ne faites pas la morale en roulant';

  @override
  String get coachTip3Body =>
      'En circulation, gardez des remarques courtes, calmes et concrètes. Gardez le bilan détaillé et les notes une fois le véhicule en mode Park.';

  @override
  String get coachTip4Title =>
      'Développez une anticipation visuelle de 12–15 secondes';

  @override
  String get coachTip4Body =>
      'Demandez à l\'apprenti d\'annoncer les dangers 1 à 2 pâtés de maisons devant (feux stop, portières, piétons, feux verts anciens) pour éviter de fixer le capot.';

  @override
  String coachDisclaimer(String publisher) {
    return 'Outil indépendant créé par $publisher. Sans affiliation avec aucun RMV ou DMV. Vérifiez toujours les règles en vigueur sur le site officiel .gov de votre État.';
  }

  @override
  String get coachRoadTestTitle => 'Liste pour le jour de l\'examen pratique';

  @override
  String get coachRoadTestSubtitle =>
      'Documents, contrôle du véhicule et erreurs éliminatoires';

  @override
  String get coachRoadTestBringHeading => 'À apporter';

  @override
  String get coachRoadTestBring1 =>
      'Permis d\'apprenti valide et pièces d\'identité / formulaires requis.';

  @override
  String get coachRoadTestBring2 =>
      'Carnet de conduite imprimé et signé (exportez le PDF depuis Carnet ou Réglages).';

  @override
  String get coachRoadTestBring3 =>
      'Accompagnateur titulaire du permis (21+ ans, 1+ an d\'expérience) avec son permis.';

  @override
  String get coachRoadTestBring4 =>
      'Certificat d\'immatriculation et attestation d\'assurance en cours de validité.';

  @override
  String get coachRoadTestVehicleHeading =>
      'Contrôle du véhicule (vérifié avant le départ)';

  @override
  String get coachRoadTestVehicle1 =>
      'Feux stop, clignotants, phares, klaxon et essuie-glaces en parfait état.';

  @override
  String get coachRoadTestVehicle2 =>
      'Vignette d\'inspection valide, pare-brise sans fissure gênante et pneus en bon état.';

  @override
  String get coachRoadTestVehicle3 =>
      'Frein de secours accessible au centre (exigé dans certains États comme le MA).';

  @override
  String get coachRoadTestVehicle4 =>
      'Siège passager propre et tableau de bord sans voyant d\'alerte.';

  @override
  String get coachRoadTestFailHeading =>
      'Erreurs fréquentes entraînant un échec immédiat';

  @override
  String get coachRoadTestFail1 =>
      'Ne pas marquer l\'arrêt complet à un panneau STOP.';

  @override
  String get coachRoadTestFail2 =>
      'Oublier de vérifier l\'angle mort par-dessus l\'épaule lors d\'un changement de voie ou d\'une insertion.';

  @override
  String get coachRoadTestFail3 =>
      'Ne pas céder le passage aux piétons ou aux véhicules arrivant en face lors d\'un virage à gauche.';

  @override
  String get coachRoadTestFail4 =>
      'Excès de vitesse en zone scolaire ou résidentielle, ou heurt du trottoir en se garant.';

  @override
  String get settingsSectionProfile => 'Profil';

  @override
  String get settingsSectionDrivingGoals => 'Conduite et objectifs';

  @override
  String get settingsSectionBackupExport => 'Sauvegarde et export';

  @override
  String get settingsSectionAbout => 'À propos';

  @override
  String get settingsSectionDangerZone => 'Zone sensible';

  @override
  String get settingsYouSupervisor => 'Vous (accompagnateur)';

  @override
  String get settingsLearner => 'Apprenti';

  @override
  String get settingsRenameLearner => 'Renommer l\'apprenti';

  @override
  String get settingsAddAnotherLearner => 'Ajouter un autre apprenti';

  @override
  String get settingsDeleteLearnerMenu => 'Supprimer l\'apprenti';

  @override
  String get settingsSwitchLearner => 'Changer d\'apprenti';

  @override
  String get settingsState => 'État';

  @override
  String get settingsPermitIssueDate => 'Date du permis';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Langue du système';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSpanish => 'Español';

  @override
  String get settingsLanguagePortuguese => 'Português (Brasil)';

  @override
  String get settingsLanguageFrench => 'Français';

  @override
  String get settingsTargetHours => 'Objectif d\'heures';

  @override
  String get settingsNightStarts => 'Début de conduite de nuit';

  @override
  String get settingsNightEnds => 'Fin de conduite de nuit';

  @override
  String get settingsNightWindowHelper =>
      'Utilise l\'horloge de l\'appareil (sans GPS) pour répartir automatiquement jour et nuit selon les heures de début et de fin.';

  @override
  String get settingsPreDriveChecklist => 'Vérification avant départ';

  @override
  String get settingsBackupSubtitle => 'Séances, compétences et badges';

  @override
  String settingsStateDmv(String stateName) {
    return 'DMV/RMV — $stateName';
  }

  @override
  String get settingsWebsiteGuide => 'Site web et guide';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsCurriculumSources => 'Sources du programme';

  @override
  String get settingsVersion => 'Version';

  @override
  String settingsIndependentDisclaimer(String publisher) {
    return 'Application indépendante par $publisher. Sans affiliation avec aucun RMV ou DMV.';
  }

  @override
  String get settingsWipeAllData => 'Effacer toutes les données';

  @override
  String get settingsEditTargetHoursTitle => 'Modifier l\'objectif d\'heures';

  @override
  String get settingsTotalSupervisedHours => 'Heures supervisées totales';

  @override
  String get settingsNightDrivingHours => 'Heures de conduite de nuit';

  @override
  String get settingsEditLearnerNameTitle => 'Modifier le nom de l\'apprenti';

  @override
  String get settingsAddNewLearnerTitle => 'Ajouter un nouvel apprenti';

  @override
  String get settingsAddNewLearnerHint => 'ex. : Claire';

  @override
  String get settingsDeleteLearnerTitle => 'Supprimer l\'apprenti ?';

  @override
  String settingsDeleteLearnerBody(String name) {
    return 'Voulez-vous vraiment supprimer « $name » et tout son historique de conduite ?';
  }

  @override
  String get settingsThisLearner => 'cet apprenti';

  @override
  String get settingsWipeDialogTitle => 'Effacer toutes les données ?';

  @override
  String get settingsWipeDialogBody =>
      'Cela supprime définitivement tous les apprentis, séances et progrès sur cet appareil. Action irréversible.';

  @override
  String get settingsWipeConfirmLabel => 'Tapez EFFACER pour confirmer';

  @override
  String get settingsWipeConfirmKeyword => 'EFFACER';

  @override
  String get settingsWipeButton => 'Effacer';

  @override
  String get settingsNoLearnerBackup =>
      'Aucun profil d\'apprenti à sauvegarder.';

  @override
  String get settingsSelectLearnerFirst =>
      'Veuillez d\'abord sélectionner ou créer un profil d\'apprenti.';

  @override
  String settingsMergedBackup(int added, int updated, int evals) {
    return 'Sauvegarde fusionnée : $added nouvelles séances, $updated mises à jour, $evals évaluations !';
  }

  @override
  String get settingsYourNameTitle => 'Votre nom';

  @override
  String get settingsNameLabel => 'Nom';

  @override
  String get settingsNameHint => 'ex. : Maman, Papa ou nom complet';

  @override
  String get settingsInitialsLabel => 'Initiales (pour le carnet PDF)';

  @override
  String get settingsInitialsHint => 'ex. : JS';

  @override
  String get settingsNoLogsPdf => 'Aucune séance disponible à exporter.';

  @override
  String get settingsSearchStateHint => 'Rechercher un État ou code (ex. : MA)';

  @override
  String get settingsNoMatchingStates => 'Aucun État correspondant';

  @override
  String get goalReachedBadge => 'OBJECTIF ATTEINT';

  @override
  String get goalReachedTitle => 'Toutes les heures requises enregistrées';

  @override
  String goalReachedBodyWithNight(
    String learnerName,
    int totalHours,
    int nightHours,
    String stateName,
  ) {
    return '$learnerName a accompli les $totalHours heures (dont $nightHours heures de nuit) requises pour $stateName. Prenez un moment pour célébrer cette étape ensemble.';
  }

  @override
  String goalReachedBodyNoNight(
    String learnerName,
    int totalHours,
    String stateName,
  ) {
    return '$learnerName a accompli les $totalHours heures supervisées requises pour $stateName. Prenez un moment pour célébrer cette étape ensemble.';
  }

  @override
  String get goalReachedTotalLabel => 'Heures totales';

  @override
  String get goalReachedNightLabel => 'Heures de nuit';

  @override
  String get goalReachedDrivesLabel => 'Séances enregistrées';

  @override
  String get goalReachedExportPdf => 'Exporter le carnet officiel PDF';

  @override
  String get homeHoursCompleteReady =>
      'Heures requises complètes · Exporter PDF';

  @override
  String homeTotalMetNightRemaining(String hours) {
    return 'Total atteint · $hours h de nuit restantes';
  }

  @override
  String roadmapNightRemainingLower(String hours) {
    return '$hours h de nuit restantes';
  }

  @override
  String get pdfExportDialogTitle => 'Exporter le carnet imprimable';

  @override
  String get pdfExportLearnerNameLabel => 'Nom complet de l\'apprenti';

  @override
  String get pdfExportLearnerNameHelper =>
      'Vérifiez que ce nom correspond à celui du permis d\'apprentissage.';

  @override
  String get pdfExportIncludeInitialsTitle => 'Colonne vierge d\'initiales';

  @override
  String pdfExportInitialsStateRequired(String stateName) {
    return 'Activé par défaut pour $stateName (initiales ou signature par séance).';
  }

  @override
  String pdfExportInitialsStateOptional(String stateName) {
    return 'Facultatif — non requis par séance en $stateName.';
  }

  @override
  String get pdfExportEditReminder =>
      'Besoin de corriger une date, une durée ou une condition ? Vous pouvez modifier chaque séance dans le Carnet avant d\'exporter.';

  @override
  String get pdfExportConfirmButton => 'Exporter en PDF';

  @override
  String get pdfExportPermitDateLabel =>
      'Date de délivrance du permis (facultatif)';

  @override
  String get pdfExportPermitDateBlankHint =>
      'Laisser vide pour écrire après impression';

  @override
  String get pdfExportClearDateTooltip => 'Effacer la date';

  @override
  String get activeDriveNotifChannelName => 'Minuteur de conduite active';

  @override
  String get activeDriveNotifChannelDesc =>
      'Affiche un minuteur en direct dans la barre d\'état et l\'écran de verrouillage lorsque vous quittez l\'app pendant une conduite active.';

  @override
  String get activeDriveNotifRunningTitle => 'Conduite active';

  @override
  String activeDriveNotifRunningBody(String appName) {
    return 'Minuteur en cours — touchez pour revenir à $appName';
  }

  @override
  String get activeDriveNotifPausedTitle => 'Conduite en pause';

  @override
  String activeDriveNotifPausedBody(String time, String appName) {
    return 'En pause à $time — touchez pour revenir à $appName';
  }
}
