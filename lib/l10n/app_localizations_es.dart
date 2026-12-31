// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String appTitle(String appName) {
    return '$appName';
  }

  @override
  String get navDashboard => 'Inicio';

  @override
  String get navLogbook => 'Bitácora';

  @override
  String get navCoach => 'Guía';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonAdd => 'Agregar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonSkip => 'Omitir';

  @override
  String get commonStop => 'Detener';

  @override
  String get commonNotSet => 'Sin configurar';

  @override
  String get commonNotRecorded => 'No registrado';

  @override
  String get commonNotSpecified => 'No especificado';

  @override
  String get commonNone => 'Ninguno';

  @override
  String get commonActive => 'Activa';

  @override
  String get commonSkills => 'Habilidades';

  @override
  String get commonSupervisor => 'Supervisor';

  @override
  String get weatherClear => 'Despejado / Seco';

  @override
  String get weatherRainLight => 'Lluvia ligera / Piso mojado';

  @override
  String get weatherRainHeavy => 'Lluvia fuerte / Aguacero';

  @override
  String get weatherSnowIce => 'Nieve / Hielo / Aguanieve';

  @override
  String get weatherFog => 'Niebla / Baja visibilidad';

  @override
  String get weatherWind => 'Viento fuerte';

  @override
  String get roadParkingLot => 'Estacionamiento';

  @override
  String get roadResidential => 'Residencial';

  @override
  String get roadUrban => 'Urbano / Varios carriles';

  @override
  String get roadRural => 'Rural / Carretera';

  @override
  String get roadHighway => 'Autopista';

  @override
  String get vehicleSedan => 'Sedán';

  @override
  String get vehicleHatchback => 'Hatchback';

  @override
  String get vehicleSuv => 'SUV';

  @override
  String get vehiclePickup => 'Camioneta';

  @override
  String get vehicleWagon => 'Vagoneta';

  @override
  String get vehicleCoupe => 'Cupé';

  @override
  String get vehicleMinivan => 'Minivan';

  @override
  String get ratingNeedsHelp => 'Necesita ayuda';

  @override
  String get ratingProficient => 'Competente';

  @override
  String get ratingIndependent => 'Independiente';

  @override
  String get ratingIndependentMastered => 'Independiente / Dominado';

  @override
  String get ratingNotGraded => 'Sin evaluar';

  @override
  String get onboardingTagline =>
      '100% Sin conexión  •  Sin GPS  •  Sin cuentas';

  @override
  String get onboardingStep1 => '1. Perfil y estado';

  @override
  String get onboardingStep2 => '2. Cómo funciona';

  @override
  String get onboardingLearnerNameLabel => 'Nombre del aprendiz';

  @override
  String get onboardingLearnerNameHint => 'p. ej., Alex';

  @override
  String get onboardingLearnerNameError => 'Ingresa el nombre del aprendiz';

  @override
  String get onboardingSupervisorNameLabel =>
      'Tu nombre (conductor supervisor)';

  @override
  String get onboardingSupervisorNameHint =>
      'p. ej., Mamá, Papá o nombre completo';

  @override
  String get onboardingSupervisorNameError =>
      'Ingresa el nombre del supervisor';

  @override
  String get onboardingStateRulesLabel => 'Reglas de licencia del estado';

  @override
  String onboardingStateRequirementsHeader(String stateName) {
    return 'REQUISITOS DE $stateName';
  }

  @override
  String onboardingTotalHours(String value) {
    return 'Total: $value';
  }

  @override
  String onboardingNightHours(String value) {
    return 'Noche: $value';
  }

  @override
  String onboardingHoursCount(int hours) {
    return '$hours h';
  }

  @override
  String get onboardingNoMin => 'Sin mínimo';

  @override
  String get onboardingRecommended => 'Recomendado';

  @override
  String get onboardingPermitDateLabel => 'Fecha del permiso (opcional)';

  @override
  String get onboardingPermitDateHint =>
      'Toca para seguir el periodo de espera de 6 meses';

  @override
  String get onboardingNextButton => 'Siguiente: Cómo funciona';

  @override
  String onboardingGuideTitle(String appName) {
    return 'Cómo funciona $appName';
  }

  @override
  String get onboardingGuideSubtitle =>
      'Un resumen rápido antes de tu primera sesión supervisada.';

  @override
  String get onboardingCardHoursTitle => 'Registra horas supervisadas';

  @override
  String get onboardingCardHoursBody =>
      'Cronometra las prácticas en privado y sin conexión, y exporta una bitácora imprimible cuando estén listos para el examen práctico.';

  @override
  String get onboardingCardCurriculumTitle => 'Fases, lecciones y tareas';

  @override
  String get onboardingCardCurriculumBody =>
      'Avanza al ritmo del aprendiz por 6 fases estructuradas divididas en lecciones enfocadas y tareas breves que puedes calificar en el momento.';

  @override
  String get onboardingCardCuesTitle => 'Indicaciones del supervisor';

  @override
  String get onboardingCardCuesBody =>
      'Recordatorios breves para el copiloto te indican en qué enfocarte durante la práctica: mantén la calma y comenta los detalles al estacionar.';

  @override
  String get onboardingTrackerTitle => 'Tu pista de progreso en carretera';

  @override
  String get onboardingTrackerSubtitle =>
      'Elige la silueta del vehículo y el color de pintura que avanza hacia el Examen Práctico al registrar horas.';

  @override
  String get onboardingVehicleStyle => 'ESTILO DE VEHÍCULO';

  @override
  String get onboardingPaintColor => 'COLOR DE PINTURA';

  @override
  String onboardingDisclaimer(String appName, String publisher) {
    return '$appName es un registro de práctica y guía de acompañamiento de $publisher: no es una herramienta de enseñanza principal ni reemplaza la instrucción profesional de manejo, y no está afiliada con ningún RMV/DMV estatal. Verifica siempre los requisitos vigentes en tu estado.';
  }

  @override
  String get onboardingLetsDrive => '¡A manejar!';

  @override
  String get homeStartDrive => 'INICIAR MANEJO';

  @override
  String get homeResumeDrive => 'REANUDAR';

  @override
  String get homeLogPast => 'Agregar';

  @override
  String get homeRecentDrives => 'SESIONES RECIENTES';

  @override
  String get homeOpenLogbook => 'Abrir bitácora';

  @override
  String homeViewAll(int count) {
    return 'Ver todo ($count)';
  }

  @override
  String get homeDrivePaused => 'MANEJO EN PAUSA';

  @override
  String get homeActiveDriveRunning => 'SESIÓN EN CURSO';

  @override
  String homeElapsedTapToOpen(String time) {
    return '$time transcurridos — toca para abrir';
  }

  @override
  String get homeSupervisedHours => 'HORAS SUPERVISADAS';

  @override
  String homeOfTotalHrs(int hours) {
    return '/ $hours h';
  }

  @override
  String get homeHrsLogged => 'h registradas';

  @override
  String get homeNightLabel => 'Noche';

  @override
  String homeSkillsCount(int earned) {
    return 'Habilidades ($earned/6)';
  }

  @override
  String homeTestEligible(String date) {
    return 'Elegible examen $date';
  }

  @override
  String get homePermitHoldComplete => 'Espera del permiso cumplida';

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
    return 'PRÁCTICA DE HOY • FASE $number';
  }

  @override
  String homeLessonTitle(String number, String title) {
    return 'Lección $number: $title';
  }

  @override
  String homeFocusPrefix(String tasks) {
    return 'Enfoque: $tasks';
  }

  @override
  String get homeNoDrivesTitle => 'Aún no hay sesiones registradas';

  @override
  String get homeNoDrivesSubtitle =>
      'Toca INICIAR MANEJO desde el asiento del copiloto para cronometrar una sesión y seguir las indicaciones en vivo.';

  @override
  String get homeDriveBadgeLabel => 'SESIÓN';

  @override
  String homeDayMinutes(int minutes) {
    return 'Día ${minutes}m';
  }

  @override
  String homeNightMinutes(int minutes) {
    return 'Noche ${minutes}m';
  }

  @override
  String homeDayHours(String hours) {
    return 'Día ${hours}h';
  }

  @override
  String homeNightHours(String hours) {
    return 'Noche ${hours}h';
  }

  @override
  String plateStateLearner(String stateName) {
    return 'Aprendiz de $stateName';
  }

  @override
  String get plateHoldMet => '6 meses cumplidos';

  @override
  String plateDaysToRoadTest(int days) {
    return '${days}d para examen';
  }

  @override
  String get plateCustomizeVehicleTooltip => 'Personalizar vehículo';

  @override
  String get vehicleGarageTitle => 'Personaliza tu auto';

  @override
  String get vehicleGarageSubtitle =>
      'Elige la silueta del vehículo y el color para tu pista de progreso.';

  @override
  String get vehicleGarageSave => 'Guardar vehículo';

  @override
  String get highwayRoadTop => 'EXAMEN';

  @override
  String get highwayRoadBottom => 'VIAL';

  @override
  String get checklistTitle => 'Revisión previa al manejo';

  @override
  String get checklistItemSeat => 'Asiento y volante ajustados';

  @override
  String get checklistItemMirrors =>
      'Espejos ajustados (retrovisor y laterales)';

  @override
  String get checklistItemSeatbelts => 'Cinturones abrochados';

  @override
  String get checklistItemLights => 'Luces, limpiaparabrisas y clima listos';

  @override
  String get checklistItemPhone => 'Teléfono del aprendiz guardado';

  @override
  String get checklistDontShow =>
      'No mostrar antes de manejar (puedes reactivarlo en Ajustes)';

  @override
  String get checklistStartTimer => 'INICIAR CRONÓMETRO';

  @override
  String get roadmapCardTitle => 'Camino a la licencia completa';

  @override
  String roadmapStepProgress(int current, int total, String title) {
    return 'Paso $current de $total: $title';
  }

  @override
  String roadmapHoursOf(int logged, int required) {
    return '$logged de $required h';
  }

  @override
  String roadmapTestEligibleLower(String date) {
    return 'elegible examen $date';
  }

  @override
  String get roadmapPermitHoldCompleteLower => 'espera del permiso cumplida';

  @override
  String roadmapGeneralOutline(String stateName) {
    return 'Guía general. Consulta las reglas de $stateName para más detalles.';
  }

  @override
  String get activeDriveTitle => 'Sesión en curso';

  @override
  String get activeDriveShortSessionTitle => 'Sesión corta';

  @override
  String get activeDriveShortSessionBody =>
      'Esta sesión duró menos de 5 minutos. ¿Deseas registrar este tiempo o descartarlo?';

  @override
  String get activeDriveLogTime => 'Registrar tiempo';

  @override
  String get activeDriveContinue => 'Continuar sesión';

  @override
  String get activeDriveDisregard => 'Descartar sesión';

  @override
  String get activeDriveStopTitle => '¿Detener la sesión de manejo?';

  @override
  String get activeDriveStopBody =>
      '¿Seguro que deseas detener el cronómetro y revisar esta sesión?';

  @override
  String get activeDriveCurriculumTitle => 'Plan de manejo';

  @override
  String activeDriveTaskCount(int count) {
    return '$count tareas';
  }

  @override
  String get activeDriveKeepAwakeOn => 'Mantener pantalla encendida: SÍ';

  @override
  String get activeDriveKeepAwakeOff => 'Mantener pantalla encendida: NO';

  @override
  String get activeDriveKeepAwakeEnabledMsg =>
      'La pantalla permanecerá encendida durante esta sesión.';

  @override
  String get activeDriveKeepAwakeDisabledMsg =>
      'Se restauró el reposo normal de pantalla.';

  @override
  String get activeDriveBrowseCurriculumTooltip => 'Ver plan de manejo';

  @override
  String get activeDriveBrowseAllButton => 'Ver las 6 fases y lecciones';

  @override
  String get activeDriveTimeLabel => 'TIEMPO DE MANEJO';

  @override
  String get activeDriveDayBadge => 'DÍA';

  @override
  String get activeDriveNightBadge => 'NOCHE';

  @override
  String get activeDrivePaused => 'EN PAUSA';

  @override
  String get activeDriveResume => 'REANUDAR';

  @override
  String get activeDrivePause => 'PAUSAR';

  @override
  String get activeDriveStopButton => 'TERMINAR';

  @override
  String activeDrivePhaseHeader(int number, String title) {
    return 'FASE $number: $title';
  }

  @override
  String get activeDriveCoachingCueHeader => 'CONSEJO PARA EL COPILOTO';

  @override
  String activeDriveTasksForLesson(String number) {
    return 'Tareas de la Lección $number';
  }

  @override
  String activeDriveTasksMarked(int marked, int total) {
    return '$marked/$total evaluadas';
  }

  @override
  String get activeDriveViewRubricTooltip => 'Ver detalles y rúbrica';

  @override
  String get activeDriveEvaluationRubric => 'Rúbrica de evaluación:';

  @override
  String get summaryTitle => 'Resumen de la sesión';

  @override
  String summaryTotalTimeMinutes(int minutes) {
    return 'Tiempo total: $minutes minutos';
  }

  @override
  String get summaryTimeSplit => 'Distribución de tiempo (editable)';

  @override
  String get summaryTimeSplitHelper =>
      'Calculado según la hora de inicio y fin usando tu horario nocturno en Ajustes (sin GPS).';

  @override
  String get summaryDayMinutes => 'Minutos de día';

  @override
  String get summaryNightMinutes => 'Minutos de noche';

  @override
  String summaryActualDriveMinutes(int minutes) {
    return 'Manejo real: $minutes min';
  }

  @override
  String get summaryActualDriveUnderOneMin => 'Manejo real: < 1 min';

  @override
  String summaryLoggedHours(String hours) {
    return 'Registrado: $hours h';
  }

  @override
  String get summaryDayHours => 'Horas de día';

  @override
  String get summaryNightHours => 'Horas de noche';

  @override
  String get summaryLocationLabel => 'Ubicación';

  @override
  String get summaryLocationHint => 'p. ej., Autopista, Estacionamiento';

  @override
  String get summaryRoadEnvironments => 'Tipos de vía practicados';

  @override
  String get summarySupervisingDriver => 'Conductor supervisor';

  @override
  String get summaryWeather => 'Clima';

  @override
  String get summaryNotesLabel => 'Notas';

  @override
  String get summaryNotesHint => '¿Qué practicaron?';

  @override
  String get summarySaveButton => 'Guardar sesión';

  @override
  String get summaryDiscardButton => 'Descartar sesión';

  @override
  String get summarySkillsPracticedGraded =>
      'Habilidades practicadas y evaluadas';

  @override
  String get summaryTagSkills => 'Agregar habilidades';

  @override
  String get summaryEditSkills => 'Editar habilidades';

  @override
  String get summaryNoSkillsTagged =>
      'No se marcaron habilidades en esta sesión.\nToca \"+ Agregar habilidades\" arriba para registrar tu progreso.';

  @override
  String get summarySelectPracticedSkills =>
      'Seleccionar habilidades practicadas';

  @override
  String summaryLessonNumber(String number) {
    return 'Lección $number';
  }

  @override
  String get summaryErrorNoActiveLearner => 'Error: No hay aprendiz activo.';

  @override
  String get summaryBadgeUnlockedTitle => '¡Insignia desbloqueada!';

  @override
  String get summaryAwesome => '¡Genial!';

  @override
  String get manualEditLogTitle => 'Editar registro';

  @override
  String get manualAddHoursTitle => 'Agregar horas pasadas';

  @override
  String get manualDeleteLogTooltip => 'Eliminar registro';

  @override
  String get manualDeleteEntryTitle => '¿Eliminar registro?';

  @override
  String get manualDeleteEntryBody =>
      '¿Seguro que deseas eliminar esta sesión? Esta acción no se puede deshacer.';

  @override
  String get manualEnterDurationError => 'Ingresa la duración del manejo.';

  @override
  String get manualManuallyAddedNote => 'Agregado manualmente';

  @override
  String get manualDateLabel => 'Fecha';

  @override
  String get manualStartTimeLabel => 'Hora de inicio';

  @override
  String get manualDurationLabel => 'Duración (minutos)';

  @override
  String get manualDurationHoursLabel => 'Duración (horas)';

  @override
  String manualLegacyRoundedNote(int minutes, String hours) {
    return 'Registrado originalmente como $minutes min — redondeado a ${hours}h';
  }

  @override
  String quarterHourTotalLabel(String hours) {
    return 'Total: $hours h';
  }

  @override
  String get manualSkillsPracticed => 'Habilidades practicadas';

  @override
  String get manualAddTagSkills => 'Agregar habilidades';

  @override
  String get manualTagPracticedSkills => 'Marcar habilidades practicadas';

  @override
  String get manualChangeGradeTooltip => 'Cambiar calificación / Ver rúbrica';

  @override
  String get manualRemoveSkillTooltip => 'Quitar habilidad';

  @override
  String get manualSelectMastery => 'Selecciona el nivel de dominio:';

  @override
  String get manualFallbackLevel1 => 'Requiere intervención o guía directa';

  @override
  String get manualFallbackLevel2 =>
      'Ejecuta con seguridad con indicaciones ocasionales';

  @override
  String get manualFallbackLevel3 => 'Ejecución impecable sin recordatorios';

  @override
  String get logbookLogPastTooltip => 'Agregar sesión';

  @override
  String get logbookExportTooltip => 'Exportar, respaldar y combinar';

  @override
  String logbookMergedSummary(int added, int updated, int evals) {
    return 'Combinado: $added sesiones nuevas, $updated actualizadas, $evals evaluaciones.';
  }

  @override
  String get logbookNoLogsExport => 'No hay sesiones para exportar.';

  @override
  String get logbookMenuPdf => 'Bitácora imprimible (PDF en inglés)';

  @override
  String get logbookMenuBackup => 'Respaldar (.shotgun)';

  @override
  String get logbookMenuRestore => 'Restaurar o combinar respaldo';

  @override
  String get logbookEmptyTitle => 'Tu bitácora está vacía';

  @override
  String get logbookEmptySubtitle =>
      'Las sesiones completadas y manuales aparecerán aquí, listas para combinar o imprimir para el DMV.';

  @override
  String get logbookMetricDrives => 'SESIONES';

  @override
  String get logbookMetricDay => 'DÍA';

  @override
  String get logbookMetricNight => 'NOCHE';

  @override
  String logbookSupPrefix(String name) {
    return 'Sup: $name';
  }

  @override
  String detailTitle(int number) {
    return 'Detalles de la sesión #$number';
  }

  @override
  String get detailTotalTime => 'Tiempo total';

  @override
  String get detailDayTime => 'Tiempo de día';

  @override
  String get detailNightTime => 'Tiempo de noche';

  @override
  String get detailDriveConditions => 'Condiciones del manejo';

  @override
  String get detailRoadTypes => 'Tipos de vía';

  @override
  String get detailNotesObservations => 'Notas y observaciones';

  @override
  String get detailSkillsScored => 'Habilidades evaluadas';

  @override
  String get detailNoSkillsScored =>
      'No se evaluaron tareas del plan durante esta sesión.';

  @override
  String get detailGeneralSkills => 'Habilidades generales de manejo';

  @override
  String get detailEditThisLog => 'Editar esta sesión';

  @override
  String get coachFullTitle => 'Plan de manejo y dominio';

  @override
  String get coachTabRoadmap => 'Plan';

  @override
  String get coachTabSkills => 'Habilidades';

  @override
  String get coachTabParentGuide => 'Guía familiar';

  @override
  String get coachCurriculumPhases => 'Fases del plan';

  @override
  String get coachOverallMastery => 'Dominio general del plan';

  @override
  String coachMicroSkillsMastered(int mastered, int total) {
    return '$mastered de $total habilidades dominadas (Nivel 3)';
  }

  @override
  String get coachPhasesSummary =>
      '6 fases • 21 lecciones • Evaluado con rúbrica';

  @override
  String get coachBadgesTitle => 'Insignias de fase';

  @override
  String coachBadgesUnlockedCount(int earned) {
    return '$earned/6 desbloqueadas';
  }

  @override
  String get coachBadgeUnlocked => 'DESBLOQUEADA';

  @override
  String coachBadgeDonePercent(int percent) {
    return '$percent% listo';
  }

  @override
  String coachPhaseTitle(int number, String title) {
    return 'Fase $number: $title';
  }

  @override
  String coachPhaseTargetHours(int min, int max, String environment) {
    return '$min–$max h • $environment';
  }

  @override
  String coachTasksMastered(int mastered, int total) {
    return '$mastered/$total tareas dominadas';
  }

  @override
  String coachPracticedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Practicada $count veces',
      one: 'Practicada 1 vez',
    );
    return '$_temp0';
  }

  @override
  String get coachManualSetRating => 'Asignar o actualizar calificación:';

  @override
  String get coachAttributionsTitle => 'Fuentes del plan de estudios';

  @override
  String get coachAttributionsIntro =>
      'Este plan estructurado se basa en estándares y guías públicas de educación vial para jóvenes, incluyendo:';

  @override
  String get coachStatMastered => 'Dominadas';

  @override
  String get coachStatRemaining => 'Pendientes';

  @override
  String get coachCatNeedsHelp => 'Necesita ayuda (Nivel 1)';

  @override
  String get coachCatProficient => 'Competente (Nivel 2)';

  @override
  String get coachCatMastered => 'Dominadas (Nivel 3)';

  @override
  String get coachCatUpcoming => 'Próximas / Sin evaluar';

  @override
  String coachPhaseLessonRef(int phase, String lesson) {
    return 'Fase $phase • Lección $lesson';
  }

  @override
  String coachStateRequirementsTitle(String stateName, String stateCode) {
    return 'Requisitos de $stateName ($stateCode)';
  }

  @override
  String coachTotalHrsTotal(int hours) {
    return '$hours h en total';
  }

  @override
  String get coachNoRequiredHours => 'Sin horas obligatorias';

  @override
  String coachNightHrsShort(int hours) {
    return '$hours noche';
  }

  @override
  String coachRecNightHrsShort(int hours) {
    return 'Rec. $hours+ noche';
  }

  @override
  String get coachTotalRequiredLabel => 'Total requerido';

  @override
  String get coachNightRequiredLabel => 'Noche requerida';

  @override
  String coachRecNightHrsFull(int hours) {
    return 'Rec. $hours+ h';
  }

  @override
  String get coachParentClassRequired =>
      '• Se requiere clase de orientación para padres o tutores en este estado.';

  @override
  String get coachWeatherRequired =>
      '• Se requiere práctica en clima adverso en este estado.';

  @override
  String coachOfficialDmvButton(String stateName) {
    return 'Sitio oficial del DMV/RMV de $stateName (.gov)';
  }

  @override
  String coachRulesLastVerified(String date) {
    return 'Reglas verificadas: $date';
  }

  @override
  String get coachReportError => 'Reportar un error';

  @override
  String get coachPlaybookHeader => 'MANUAL DEL COPILOTO';

  @override
  String get coachTip1Title => 'Usa indicaciones de \"Acción + Ubicación\"';

  @override
  String get coachTip1Body =>
      'Da instrucciones con anticipación y claridad: di \"En la próxima señal de alto, gira a la derecha\" en lugar de \"¡Gira aquí!\"';

  @override
  String get coachTip2Title => 'Acuerda una palabra de parada de emergencia';

  @override
  String get coachTip2Body =>
      'Antes de salir, acuerden una palabra innegociable (p. ej., \"ALTO YA\" o \"FRENA\"). Si la dices, el aprendiz frena de inmediato sin debatir.';

  @override
  String get coachTip3Title =>
      'Comenta al estacionar — no sermonees en tráfico';

  @override
  String get coachTip3Body =>
      'En movimiento, mantén los comentarios breves, calmados y claros. Guarda el repaso detallado y las calificaciones para cuando el auto esté estacionado.';

  @override
  String get coachTip4Title => 'Anticipa 12–15 segundos hacia adelante';

  @override
  String get coachTip4Body =>
      'Pídele al aprendiz que mencione peligros 1–2 cuadras adelante (luces de freno, puertas abriéndose, peatones, semáforos viejos en verde) para que no mire solo el cofre.';

  @override
  String coachDisclaimer(String publisher) {
    return 'Ayuda independiente creada por $publisher. Sin afiliación con ningún RMV o DMV estatal. Confirma siempre las reglas vigentes en el sitio oficial .gov de tu estado.';
  }

  @override
  String get coachRoadTestTitle => 'Lista para el día del examen práctico';

  @override
  String get coachRoadTestSubtitle =>
      'Documentos, revisión del auto y errores comunes';

  @override
  String get coachRoadTestBringHeading => 'Qué llevar';

  @override
  String get coachRoadTestBring1 =>
      'Permiso de aprendizaje vigente e identificación / formularios requeridos.';

  @override
  String get coachRoadTestBring2 =>
      'Bitácora de manejo impresa y firmada (exporta el PDF en Bitácora o Ajustes).';

  @override
  String get coachRoadTestBring3 =>
      'Acompañante con licencia (21+ años con 1+ año de experiencia) y su licencia.';

  @override
  String get coachRoadTestBring4 =>
      'Registro vigente del vehículo y comprobante de seguro.';

  @override
  String get coachRoadTestVehicleHeading =>
      'Revisión del vehículo (antes de iniciar el examen)';

  @override
  String get coachRoadTestVehicle1 =>
      'Luces de freno, direccionales, faros, claxon y limpiaparabrisas funcionando.';

  @override
  String get coachRoadTestVehicle2 =>
      'Inspección vigente, parabrisas sin grietas que obstruyan la vista y llantas en buen estado.';

  @override
  String get coachRoadTestVehicle3 =>
      'Freno de emergencia accesible desde el centro (requerido en estados como MA).';

  @override
  String get coachRoadTestVehicle4 =>
      'Asiento del copiloto limpio y tablero sin luces de advertencia.';

  @override
  String get coachRoadTestFailHeading =>
      'Errores comunes de reprobación automática';

  @override
  String get coachRoadTestFail1 =>
      'No detenerse por completo en una señal de alto (hacer alto rodado).';

  @override
  String get coachRoadTestFail2 =>
      'Omitir revisar el punto ciego por encima del hombro al cambiar de carril o incorporarse.';

  @override
  String get coachRoadTestFail3 =>
      'No ceder el paso a peatones en cruces o al tráfico que viene de frente al girar a la izquierda.';

  @override
  String get coachRoadTestFail4 =>
      'Exceder la velocidad en zona escolar o residencial, o golpear la banqueta al estacionar.';

  @override
  String get settingsSectionProfile => 'Perfil';

  @override
  String get settingsSectionDrivingGoals => 'Manejo y metas';

  @override
  String get settingsSectionBackupExport => 'Respaldo y exportación';

  @override
  String get settingsSectionAbout => 'Acerca de';

  @override
  String get settingsSectionDangerZone => 'Zona de peligro';

  @override
  String get settingsYouSupervisor => 'Tú (supervisor)';

  @override
  String get settingsLearner => 'Aprendiz';

  @override
  String get settingsRenameLearner => 'Cambiar nombre';

  @override
  String get settingsAddAnotherLearner => 'Agregar otro aprendiz';

  @override
  String get settingsDeleteLearnerMenu => 'Eliminar aprendiz';

  @override
  String get settingsSwitchLearner => 'Cambiar de aprendiz';

  @override
  String get settingsState => 'Estado';

  @override
  String get settingsPermitIssueDate => 'Fecha del permiso';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSpanish => 'Español';

  @override
  String get settingsLanguagePortuguese => 'Português (Brasil)';

  @override
  String get settingsLanguageFrench => 'Français';

  @override
  String get settingsTargetHours => 'Meta de horas';

  @override
  String get settingsNightStarts => 'Inicio de horario nocturno';

  @override
  String get settingsNightEnds => 'Fin de horario nocturno';

  @override
  String get settingsNightWindowHelper =>
      'Usa el reloj del dispositivo (sin GPS) para dividir automáticamente minutos de día y noche según la hora de inicio y fin.';

  @override
  String get settingsPreDriveChecklist => 'Lista previa al manejo';

  @override
  String get settingsBackupSubtitle => 'Sesiones, habilidades e insignias';

  @override
  String settingsStateDmv(String stateName) {
    return 'DMV/RMV de $stateName';
  }

  @override
  String get settingsWebsiteGuide => 'Sitio web y guía de uso';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsCurriculumSources => 'Fuentes del plan de estudios';

  @override
  String get settingsVersion => 'Versión';

  @override
  String settingsIndependentDisclaimer(String publisher) {
    return 'Aplicación independiente de $publisher. Sin afiliación con ningún RMV o DMV estatal.';
  }

  @override
  String get settingsWipeAllData => 'Borrar todos los datos';

  @override
  String get settingsEditTargetHoursTitle => 'Editar meta de horas';

  @override
  String get settingsTotalSupervisedHours => 'Horas supervisadas totales';

  @override
  String get settingsNightDrivingHours => 'Horas de manejo nocturno';

  @override
  String get settingsEditLearnerNameTitle => 'Editar nombre del aprendiz';

  @override
  String get settingsAddNewLearnerTitle => 'Agregar nuevo aprendiz';

  @override
  String get settingsAddNewLearnerHint => 'p. ej., Sofía';

  @override
  String get settingsDeleteLearnerTitle => '¿Eliminar aprendiz?';

  @override
  String settingsDeleteLearnerBody(String name) {
    return '¿Seguro que deseas eliminar a \"$name\" y todos sus registros de manejo?';
  }

  @override
  String get settingsThisLearner => 'este aprendiz';

  @override
  String get settingsWipeDialogTitle => '¿Borrar todos los datos?';

  @override
  String get settingsWipeDialogBody =>
      'Esto elimina permanentemente todos los aprendices, sesiones y avances en este dispositivo. No se puede deshacer.';

  @override
  String get settingsWipeConfirmLabel => 'Escribe BORRAR para confirmar';

  @override
  String get settingsWipeConfirmKeyword => 'BORRAR';

  @override
  String get settingsWipeButton => 'Borrar datos';

  @override
  String get settingsNoLearnerBackup =>
      'No hay perfil de aprendiz disponible para respaldar.';

  @override
  String get settingsSelectLearnerFirst =>
      'Selecciona o crea un perfil de aprendiz primero.';

  @override
  String settingsMergedBackup(int added, int updated, int evals) {
    return 'Respaldo combinado: $added sesiones nuevas, $updated actualizadas, $evals evaluaciones.';
  }

  @override
  String get settingsYourNameTitle => 'Tu nombre';

  @override
  String get settingsNameLabel => 'Nombre';

  @override
  String get settingsNameHint => 'p. ej., Mamá, Papá o nombre completo';

  @override
  String get settingsInitialsLabel => 'Iniciales (para la bitácora PDF)';

  @override
  String get settingsInitialsHint => 'p. ej., JS';

  @override
  String get settingsNoLogsPdf => 'No hay sesiones disponibles para exportar.';

  @override
  String get settingsSearchStateHint => 'Buscar estado o código (p. ej., MA)';

  @override
  String get settingsNoMatchingStates => 'No se encontraron estados';

  @override
  String get goalReachedBadge => 'META ALCANZADA';

  @override
  String get goalReachedTitle => 'Todas las horas requeridas registradas';

  @override
  String goalReachedBodyWithNight(
    String learnerName,
    int totalHours,
    int nightHours,
    String stateName,
  ) {
    return '$learnerName completó las $totalHours horas (incluyendo $nightHours horas nocturnas) requeridas para $stateName. Tómense un momento para celebrar juntos este logro.';
  }

  @override
  String goalReachedBodyNoNight(
    String learnerName,
    int totalHours,
    String stateName,
  ) {
    return '$learnerName completó las $totalHours horas supervisadas requeridas para $stateName. Tómense un momento para celebrar juntos este logro.';
  }

  @override
  String get goalReachedTotalLabel => 'Horas totales';

  @override
  String get goalReachedNightLabel => 'Horas nocturnas';

  @override
  String get goalReachedDrivesLabel => 'Sesiones registradas';

  @override
  String get goalReachedExportPdf => 'Exportar bitácora oficial en PDF';

  @override
  String get homeHoursCompleteReady =>
      'Horas requeridas completas · Exportar PDF';

  @override
  String homeTotalMetNightRemaining(String hours) {
    return 'Horas totales listas · faltan $hours h nocturnas';
  }

  @override
  String roadmapNightRemainingLower(String hours) {
    return 'faltan $hours h nocturnas';
  }

  @override
  String get pdfExportDialogTitle => 'Exportar bitácora imprimible';

  @override
  String get pdfExportLearnerNameLabel => 'Nombre completo del aprendiz';

  @override
  String get pdfExportLearnerNameHelper =>
      'Confirma que coincida con el nombre en el permiso de aprendizaje.';

  @override
  String get pdfExportIncludeInitialsTitle => 'Columna en blanco de iniciales';

  @override
  String pdfExportInitialsStateRequired(String stateName) {
    return 'Activado por defecto para $stateName (iniciales o firma por sesión).';
  }

  @override
  String pdfExportInitialsStateOptional(String stateName) {
    return 'Opcional: no se exige por sesión en $stateName.';
  }

  @override
  String get pdfExportEditReminder =>
      '¿Necesitas corregir una fecha, duración o condición? Puedes editar sesiones individuales en la Bitácora antes de exportar.';

  @override
  String get pdfExportConfirmButton => 'Exportar PDF';

  @override
  String get pdfExportPermitDateLabel =>
      'Fecha de emisión del permiso (opcional)';

  @override
  String get pdfExportPermitDateBlankHint =>
      'Dejar en blanco para escribir tras imprimir';

  @override
  String get pdfExportClearDateTooltip => 'Borrar fecha';

  @override
  String get activeDriveNotifChannelName => 'Temporizador de manejo activo';

  @override
  String get activeDriveNotifChannelDesc =>
      'Muestra un temporizador en vivo en la barra de estado y pantalla de bloqueo al salir de la app durante un manejo activo.';

  @override
  String get activeDriveNotifRunningTitle => 'Manejo activo';

  @override
  String activeDriveNotifRunningBody(String appName) {
    return 'Temporizador en marcha — toca para volver a $appName';
  }

  @override
  String get activeDriveNotifPausedTitle => 'Manejo en pausa';

  @override
  String activeDriveNotifPausedBody(String time, String appName) {
    return 'En pausa en $time — toca para volver a $appName';
  }
}
