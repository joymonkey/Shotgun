// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String appTitle(String appName) {
    return '$appName';
  }

  @override
  String get navDashboard => 'Início';

  @override
  String get navLogbook => 'Diário';

  @override
  String get navCoach => 'Guia';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonDone => 'Concluir';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonSkip => 'Pular';

  @override
  String get commonStop => 'Parar';

  @override
  String get commonNotSet => 'Não definido';

  @override
  String get commonNotRecorded => 'Não registrado';

  @override
  String get commonNotSpecified => 'Não especificado';

  @override
  String get commonNone => 'Nenhum';

  @override
  String get commonActive => 'Ativa';

  @override
  String get commonSkills => 'Habilidades';

  @override
  String get commonSupervisor => 'Supervisor';

  @override
  String get weatherClear => 'Limpo / Seco';

  @override
  String get weatherRainLight => 'Chuva leve / Pista molhada';

  @override
  String get weatherRainHeavy => 'Chuva forte / Temporal';

  @override
  String get weatherSnowIce => 'Neve / Gelo / Lama de neve';

  @override
  String get weatherFog => 'Neblina / Baixa visibilidade';

  @override
  String get weatherWind => 'Vento forte';

  @override
  String get roadParkingLot => 'Estacionamento';

  @override
  String get roadResidential => 'Residencial';

  @override
  String get roadUrban => 'Urbano / Múltiplas faixas';

  @override
  String get roadRural => 'Rural / Estrada';

  @override
  String get roadHighway => 'Rodovia / Via expressa';

  @override
  String get vehicleSedan => 'Sedã';

  @override
  String get vehicleHatchback => 'Hatch';

  @override
  String get vehicleSuv => 'SUV';

  @override
  String get vehiclePickup => 'Picape';

  @override
  String get vehicleWagon => 'Perua';

  @override
  String get vehicleCoupe => 'Cupê';

  @override
  String get vehicleMinivan => 'Minivan';

  @override
  String get ratingNeedsHelp => 'Precisa ajuda';

  @override
  String get ratingProficient => 'Proficiente';

  @override
  String get ratingIndependent => 'Independente';

  @override
  String get ratingIndependentMastered => 'Independente / Dominado';

  @override
  String get ratingNotGraded => 'Sem nota';

  @override
  String get onboardingTagline => '100% Offline  •  Zero GPS  •  Sem Contas';

  @override
  String get onboardingStep1 => '1. Perfil e Estado';

  @override
  String get onboardingStep2 => '2. Como funciona';

  @override
  String get onboardingLearnerNameLabel => 'Nome do Aprendiz';

  @override
  String get onboardingLearnerNameHint => 'ex.: Alex';

  @override
  String get onboardingLearnerNameError => 'Digite o nome do aprendiz';

  @override
  String get onboardingSupervisorNameLabel => 'Seu Nome (Motorista Supervisor)';

  @override
  String get onboardingSupervisorNameHint => 'ex.: Mãe, Pai ou Nome Completo';

  @override
  String get onboardingSupervisorNameError => 'Digite o nome do supervisor';

  @override
  String get onboardingStateRulesLabel => 'Regras de Habilitação do Estado';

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
    return 'Noite: $value';
  }

  @override
  String onboardingHoursCount(int hours) {
    return '$hours h';
  }

  @override
  String get onboardingNoMin => 'Sem mínimo';

  @override
  String get onboardingRecommended => 'Recomendado';

  @override
  String get onboardingPermitDateLabel => 'Data da Permissão (Opcional)';

  @override
  String get onboardingPermitDateHint =>
      'Toque para acompanhar o prazo de 6 meses';

  @override
  String get onboardingNextButton => 'Próximo: Como funciona';

  @override
  String onboardingGuideTitle(String appName) {
    return 'Como o $appName funciona';
  }

  @override
  String get onboardingGuideSubtitle =>
      'Um resumo rápido antes da sua primeira sessão supervisionada.';

  @override
  String get onboardingCardHoursTitle => 'Registre horas supervisionadas';

  @override
  String get onboardingCardHoursBody =>
      'Cronometre as práticas de forma privada e offline e exporte um diário imprimível quando estiver pronto para o exame prático.';

  @override
  String get onboardingCardCurriculumTitle => 'Fases, lições e tarefas';

  @override
  String get onboardingCardCurriculumBody =>
      'Avance no ritmo do aprendiz por 6 fases estruturadas divididas em lições focadas e tarefas curtas que você pode avaliar na hora.';

  @override
  String get onboardingCardCuesTitle => 'Dicas do supervisor';

  @override
  String get onboardingCardCuesBody =>
      'Lembretes curtos para o banco do passageiro mostram no que focar durante a prática — mantenha a calma e faça o feedback após estacionar.';

  @override
  String get onboardingTrackerTitle => 'Sua Pista de Progresso';

  @override
  String get onboardingTrackerSubtitle =>
      'Escolha o modelo e a cor do veículo que avança até a placa do Exame Prático conforme você registra horas.';

  @override
  String get onboardingVehicleStyle => 'ESTILO DO VEÍCULO';

  @override
  String get onboardingPaintColor => 'COR DA PINTURA';

  @override
  String onboardingDisclaimer(String appName, String publisher) {
    return '$appName é um registro de prática e guia de apoio da $publisher — não é uma ferramenta principal de ensino nem substitui aulas profissionais de direção, e não tem vínculo com nenhum RMV/DMV estadual. Sempre confirme os requisitos vigentes do seu estado.';
  }

  @override
  String get onboardingLetsDrive => 'Vamos Dirigir!';

  @override
  String get homeStartDrive => 'INICIAR SESSÃO';

  @override
  String get homeResumeDrive => 'RETOMAR';

  @override
  String get homeLogPast => 'Adicionar';

  @override
  String get homeRecentDrives => 'SESSÕES RECENTES';

  @override
  String get homeOpenLogbook => 'Abrir Diário';

  @override
  String homeViewAll(int count) {
    return 'Ver Tudo ($count)';
  }

  @override
  String get homeDrivePaused => 'SESSÃO PAUSADA';

  @override
  String get homeActiveDriveRunning => 'SESSÃO EM ANDAMENTO';

  @override
  String homeElapsedTapToOpen(String time) {
    return '$time decorridos — toque para abrir';
  }

  @override
  String get homeSupervisedHours => 'HORAS SUPERVISIONADAS';

  @override
  String homeOfTotalHrs(int hours) {
    return '/ $hours h';
  }

  @override
  String get homeHrsLogged => 'h registradas';

  @override
  String get homeNightLabel => 'Noite';

  @override
  String homeSkillsCount(int earned) {
    return 'Habilidades ($earned/6)';
  }

  @override
  String homeTestEligible(String date) {
    return 'Apto ao exame $date';
  }

  @override
  String get homePermitHoldComplete => 'Prazo da permissão cumprido';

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
    return 'PRÁTICA DE HOJE • FASE $number';
  }

  @override
  String homeLessonTitle(String number, String title) {
    return 'Lição $number: $title';
  }

  @override
  String homeFocusPrefix(String tasks) {
    return 'Foco: $tasks';
  }

  @override
  String get homeNoDrivesTitle => 'Nenhuma sessão registrada ainda';

  @override
  String get homeNoDrivesSubtitle =>
      'Toque em INICIAR SESSÃO no banco do passageiro para cronometrar a prática e acompanhar as dicas ao vivo.';

  @override
  String get homeDriveBadgeLabel => 'SESSÃO';

  @override
  String homeDayMinutes(int minutes) {
    return 'Dia ${minutes}m';
  }

  @override
  String homeNightMinutes(int minutes) {
    return 'Noite ${minutes}m';
  }

  @override
  String homeDayHours(String hours) {
    return 'Dia ${hours}h';
  }

  @override
  String homeNightHours(String hours) {
    return 'Noite ${hours}h';
  }

  @override
  String plateStateLearner(String stateName) {
    return 'Aprendiz de $stateName';
  }

  @override
  String get plateHoldMet => '6 meses cumpridos';

  @override
  String plateDaysToRoadTest(int days) {
    return '${days}d para o exame';
  }

  @override
  String get plateCustomizeVehicleTooltip => 'Personalizar veículo';

  @override
  String get vehicleGarageTitle => 'Personalize seu Carro';

  @override
  String get vehicleGarageSubtitle =>
      'Escolha o modelo e a cor do veículo para sua pista de progresso.';

  @override
  String get vehicleGarageSave => 'Salvar Veículo';

  @override
  String get highwayRoadTop => 'EXAME';

  @override
  String get highwayRoadBottom => 'PRÁTICO';

  @override
  String get checklistTitle => 'Checagem pré-direção';

  @override
  String get checklistItemSeat => 'Banco e volante ajustados';

  @override
  String get checklistItemMirrors =>
      'Espelhos ajustados (retrovisor e laterais)';

  @override
  String get checklistItemSeatbelts => 'Cintos de segurança afivelados';

  @override
  String get checklistItemLights =>
      'Faróis, limpadores e ar-condicionado prontos';

  @override
  String get checklistItemPhone => 'Celular do aprendiz guardado';

  @override
  String get checklistDontShow =>
      'Não mostrar antes de dirigir (reativável em Ajustes)';

  @override
  String get checklistStartTimer => 'INICIAR CRONÔMETRO';

  @override
  String get roadmapCardTitle => 'Caminho até a carteira completa';

  @override
  String roadmapStepProgress(int current, int total, String title) {
    return 'Etapa $current de $total: $title';
  }

  @override
  String roadmapHoursOf(int logged, int required) {
    return '$logged de $required h';
  }

  @override
  String roadmapTestEligibleLower(String date) {
    return 'apto ao exame $date';
  }

  @override
  String get roadmapPermitHoldCompleteLower => 'prazo da permissão cumprido';

  @override
  String roadmapGeneralOutline(String stateName) {
    return 'Resumo geral. Confira as regras de $stateName para detalhes.';
  }

  @override
  String get activeDriveTitle => 'Sessão em Andamento';

  @override
  String get activeDriveShortSessionTitle => 'Sessão Curta';

  @override
  String get activeDriveShortSessionBody =>
      'Esta sessão durou menos de 5 minutos. Deseja registrar este tempo ou descartá-lo?';

  @override
  String get activeDriveLogTime => 'Registrar Tempo';

  @override
  String get activeDriveContinue => 'Continuar Sessão';

  @override
  String get activeDriveDisregard => 'Descartar Sessão';

  @override
  String get activeDriveStopTitle => 'Encerrar Sessão?';

  @override
  String get activeDriveStopBody =>
      'Tem certeza de que deseja parar o cronômetro e revisar esta sessão?';

  @override
  String get activeDriveCurriculumTitle => 'Plano de Direção';

  @override
  String activeDriveTaskCount(int count) {
    return '$count tarefas';
  }

  @override
  String get activeDriveKeepAwakeOn => 'Manter tela ligada: SIM';

  @override
  String get activeDriveKeepAwakeOff => 'Manter tela ligada: NÃO';

  @override
  String get activeDriveKeepAwakeEnabledMsg =>
      'A tela permanecerá ligada durante esta sessão.';

  @override
  String get activeDriveKeepAwakeDisabledMsg =>
      'Suspensão da tela restaurada ao padrão do sistema.';

  @override
  String get activeDriveBrowseCurriculumTooltip => 'Ver Plano de Direção';

  @override
  String get activeDriveBrowseAllButton => 'Ver Todas as 6 Fases e Lições';

  @override
  String get activeDriveTimeLabel => 'TEMPO DE DIREÇÃO';

  @override
  String get activeDriveDayBadge => 'DIA';

  @override
  String get activeDriveNightBadge => 'NOITE';

  @override
  String get activeDrivePaused => 'PAUSADO';

  @override
  String get activeDriveResume => 'RETOMAR';

  @override
  String get activeDrivePause => 'PAUSAR';

  @override
  String get activeDriveStopButton => 'ENCERRAR';

  @override
  String activeDrivePhaseHeader(int number, String title) {
    return 'FASE $number: $title';
  }

  @override
  String get activeDriveCoachingCueHeader => 'DICA PARA O SUPERVISOR';

  @override
  String activeDriveTasksForLesson(String number) {
    return 'Tarefas da Lição $number';
  }

  @override
  String activeDriveTasksMarked(int marked, int total) {
    return '$marked/$total avaliadas';
  }

  @override
  String get activeDriveViewRubricTooltip => 'Ver Detalhes e Critérios';

  @override
  String get activeDriveEvaluationRubric => 'Critérios de Avaliação:';

  @override
  String get summaryTitle => 'Resumo da Sessão';

  @override
  String summaryTotalTimeMinutes(int minutes) {
    return 'Tempo Total: $minutes minutos';
  }

  @override
  String get summaryTimeSplit => 'Divisão de Tempo (Editável)';

  @override
  String get summaryTimeSplitHelper =>
      'Calculado pelos horários de início e fim usando seu horário noturno em Ajustes (sem GPS).';

  @override
  String get summaryDayMinutes => 'Minutos de Dia';

  @override
  String get summaryNightMinutes => 'Minutos de Noite';

  @override
  String summaryActualDriveMinutes(int minutes) {
    return 'Direção real: $minutes min';
  }

  @override
  String get summaryActualDriveUnderOneMin => 'Direção real: < 1 min';

  @override
  String summaryLoggedHours(String hours) {
    return 'Registrado: $hours h';
  }

  @override
  String get summaryDayHours => 'Horas de Dia';

  @override
  String get summaryNightHours => 'Horas de Noite';

  @override
  String get summaryLocationLabel => 'Local';

  @override
  String get summaryLocationHint => 'ex.: Rodovia, Estacionamento';

  @override
  String get summaryRoadEnvironments => 'Tipos de Via Praticados';

  @override
  String get summarySupervisingDriver => 'Motorista Supervisor';

  @override
  String get summaryWeather => 'Clima';

  @override
  String get summaryNotesLabel => 'Observações';

  @override
  String get summaryNotesHint => 'O que vocês praticaram?';

  @override
  String get summarySaveButton => 'Salvar Sessão';

  @override
  String get summaryDiscardButton => 'Descartar Sessão';

  @override
  String get summarySkillsPracticedGraded =>
      'Habilidades Praticadas e Avaliadas';

  @override
  String get summaryTagSkills => 'Marcar Habilidades';

  @override
  String get summaryEditSkills => 'Editar Habilidades';

  @override
  String get summaryNoSkillsTagged =>
      'Nenhuma habilidade marcada nesta sessão.\nToque em \"+ Marcar Habilidades\" acima para registrar o progresso.';

  @override
  String get summarySelectPracticedSkills =>
      'Selecionar Habilidades Praticadas';

  @override
  String summaryLessonNumber(String number) {
    return 'Lição $number';
  }

  @override
  String get summaryErrorNoActiveLearner => 'Erro: Nenhum aprendiz ativo.';

  @override
  String get summaryBadgeUnlockedTitle => 'Conquista Desbloqueada!';

  @override
  String get summaryAwesome => 'Incrível!';

  @override
  String get manualEditLogTitle => 'Editar Registro';

  @override
  String get manualAddHoursTitle => 'Adicionar Horas Anteriores';

  @override
  String get manualDeleteLogTooltip => 'Excluir Registro';

  @override
  String get manualDeleteEntryTitle => 'Excluir Registro?';

  @override
  String get manualDeleteEntryBody =>
      'Tem certeza de que deseja excluir esta sessão? Esta ação não pode ser desfeita.';

  @override
  String get manualEnterDurationError => 'Informe a duração da direção.';

  @override
  String get manualManuallyAddedNote => 'Adicionado manualmente';

  @override
  String get manualDateLabel => 'Data';

  @override
  String get manualStartTimeLabel => 'Hora de Início';

  @override
  String get manualDurationLabel => 'Duração (Minutos)';

  @override
  String get manualDurationHoursLabel => 'Duração (Horas)';

  @override
  String manualLegacyRoundedNote(int minutes, String hours) {
    return 'Registrado originalmente como $minutes min — arredondado para ${hours}h';
  }

  @override
  String quarterHourTotalLabel(String hours) {
    return 'Total: $hours h';
  }

  @override
  String get manualSkillsPracticed => 'Habilidades Praticadas';

  @override
  String get manualAddTagSkills => 'Adicionar Habilidades';

  @override
  String get manualTagPracticedSkills => 'Marcar Habilidades Praticadas';

  @override
  String get manualChangeGradeTooltip => 'Alterar Nota / Ver Critérios';

  @override
  String get manualRemoveSkillTooltip => 'Remover Habilidade';

  @override
  String get manualSelectMastery => 'Selecione o Nível de Domínio:';

  @override
  String get manualFallbackLevel1 => 'Requer intervenção ou orientação direta';

  @override
  String get manualFallbackLevel2 =>
      'Executa com segurança com dicas ocasionais';

  @override
  String get manualFallbackLevel3 => 'Execução impecável sem lembretes';

  @override
  String get logbookLogPastTooltip => 'Adicionar Sessão';

  @override
  String get logbookExportTooltip => 'Exportar, Backup e Mesclar';

  @override
  String logbookMergedSummary(int added, int updated, int evals) {
    return 'Mesclado: $added novas sessões, $updated atualizadas, $evals avaliações!';
  }

  @override
  String get logbookNoLogsExport => 'Não há sessões para exportar.';

  @override
  String get logbookMenuPdf => 'Diário imprimível (PDF em inglês)';

  @override
  String get logbookMenuBackup => 'Fazer backup (.shotgun)';

  @override
  String get logbookMenuRestore => 'Restaurar ou mesclar backup';

  @override
  String get logbookEmptyTitle => 'Seu diário está vazio';

  @override
  String get logbookEmptySubtitle =>
      'Sessões concluídas e registros manuais aparecerão aqui, prontos para mesclar ou imprimir para o DMV.';

  @override
  String get logbookMetricDrives => 'SESSÕES';

  @override
  String get logbookMetricDay => 'DIA';

  @override
  String get logbookMetricNight => 'NOITE';

  @override
  String logbookSupPrefix(String name) {
    return 'Sup: $name';
  }

  @override
  String detailTitle(int number) {
    return 'Detalhes da Sessão #$number';
  }

  @override
  String get detailTotalTime => 'Tempo Total';

  @override
  String get detailDayTime => 'Tempo de Dia';

  @override
  String get detailNightTime => 'Tempo de Noite';

  @override
  String get detailDriveConditions => 'Condições da Direção';

  @override
  String get detailRoadTypes => 'Tipos de Via';

  @override
  String get detailNotesObservations => 'Notas e Observações';

  @override
  String get detailSkillsScored => 'Habilidades Avaliadas';

  @override
  String get detailNoSkillsScored =>
      'Nenhuma tarefa do plano foi avaliada durante esta sessão.';

  @override
  String get detailGeneralSkills => 'Habilidades Gerais de Direção';

  @override
  String get detailEditThisLog => 'Editar Esta Sessão';

  @override
  String get coachFullTitle => 'Plano de Direção e Domínio';

  @override
  String get coachTabRoadmap => 'Plano';

  @override
  String get coachTabSkills => 'Habilidades';

  @override
  String get coachTabParentGuide => 'Guia Familiar';

  @override
  String get coachCurriculumPhases => 'Fases do Plano';

  @override
  String get coachOverallMastery => 'Domínio Geral do Plano';

  @override
  String coachMicroSkillsMastered(int mastered, int total) {
    return '$mastered de $total habilidades dominadas (Nível 3)';
  }

  @override
  String get coachPhasesSummary =>
      '6 Fases • 21 Lições • Avaliado por Critérios';

  @override
  String get coachBadgesTitle => 'Conquistas de Fase';

  @override
  String coachBadgesUnlockedCount(int earned) {
    return '$earned/6 Desbloqueadas';
  }

  @override
  String get coachBadgeUnlocked => 'DESBLOQUEADA';

  @override
  String coachBadgeDonePercent(int percent) {
    return '$percent% concluído';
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
    return '$mastered/$total tarefas dominadas';
  }

  @override
  String coachPracticedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Praticada $count vezes',
      one: 'Praticada 1 vez',
    );
    return '$_temp0';
  }

  @override
  String get coachManualSetRating => 'Definir ou Atualizar Avaliação:';

  @override
  String get coachAttributionsTitle => 'Fontes do Plano de Ensino';

  @override
  String get coachAttributionsIntro =>
      'Este plano estruturado foi adaptado de diretrizes e padrões públicos de educação de trânsito para jovens, incluindo:';

  @override
  String get coachStatMastered => 'Dominadas';

  @override
  String get coachStatRemaining => 'Restantes';

  @override
  String get coachCatNeedsHelp => 'Precisa de Ajuda (Nível 1)';

  @override
  String get coachCatProficient => 'Proficiente (Nível 2)';

  @override
  String get coachCatMastered => 'Dominadas (Nível 3)';

  @override
  String get coachCatUpcoming => 'Próximas / Não Avaliadas';

  @override
  String coachPhaseLessonRef(int phase, String lesson) {
    return 'Fase $phase • Lição $lesson';
  }

  @override
  String coachStateRequirementsTitle(String stateName, String stateCode) {
    return 'Requisitos de $stateName ($stateCode)';
  }

  @override
  String coachTotalHrsTotal(int hours) {
    return '$hours h no total';
  }

  @override
  String get coachNoRequiredHours => 'Sem horas obrigatórias';

  @override
  String coachNightHrsShort(int hours) {
    return '$hours noite';
  }

  @override
  String coachRecNightHrsShort(int hours) {
    return 'Rec. $hours+ noite';
  }

  @override
  String get coachTotalRequiredLabel => 'Total Obrigatório';

  @override
  String get coachNightRequiredLabel => 'Noite Obrigatória';

  @override
  String coachRecNightHrsFull(int hours) {
    return 'Rec. $hours+ h';
  }

  @override
  String get coachParentClassRequired =>
      '• Aula de orientação para pais ou responsáveis obrigatória neste estado.';

  @override
  String get coachWeatherRequired =>
      '• Prática em clima adverso obrigatória neste estado.';

  @override
  String coachOfficialDmvButton(String stateName) {
    return 'Site oficial do DMV/RMV de $stateName (.gov)';
  }

  @override
  String coachRulesLastVerified(String date) {
    return 'Regras verificadas: $date';
  }

  @override
  String get coachReportError => 'Relatar um erro';

  @override
  String get coachPlaybookHeader => 'MANUAL DO BANCO DO PASSAGEIRO';

  @override
  String get coachTip1Title => 'Use Comandos de \"Ação + Local\"';

  @override
  String get coachTip1Body =>
      'Dê instruções cedo e com clareza: diga \"Na próxima placa de PARE, vire à direita\" em vez de \"Vira aqui!\"';

  @override
  String get coachTip2Title => 'Combine uma Palavra de Parada de Emergência';

  @override
  String get coachTip2Body =>
      'Antes de sair, combine uma palavra inegociável (ex.: \"PARE AGORA\" ou \"FREIA\"). Se você disser, o aprendiz freia imediatamente sem discutir.';

  @override
  String get coachTip3Title =>
      'Converse Estacionado — Não Dê Sermão no Trânsito';

  @override
  String get coachTip3Body =>
      'Em movimento, mantenha o feedback calmo, curto e objetivo. Deixe revisões detalhadas e avaliações para quando o carro estiver em Park.';

  @override
  String get coachTip4Title =>
      'Desenvolva Antecipação Visual de 12–15 Segundos';

  @override
  String get coachTip4Body =>
      'Peça ao aprendiz para apontar riscos 1–2 quarteirões à frente (luzes de freio, portas abrindo, pedestres, sinais verdes antigos) para não fixar o olhar no capô.';

  @override
  String coachDisclaimer(String publisher) {
    return 'Ferramenta independente de orientação da $publisher. Sem vínculo com nenhum RMV ou DMV estadual. Confirme sempre as regras atuais no site oficial .gov do seu estado.';
  }

  @override
  String get coachRoadTestTitle => 'Checklist do Dia do Exame Prático';

  @override
  String get coachRoadTestSubtitle =>
      'Documentos, checagem do carro e erros eliminatórios';

  @override
  String get coachRoadTestBringHeading => 'O que levar';

  @override
  String get coachRoadTestBring1 =>
      'Permissão de aprendiz válida e documentos de identidade / formulários exigidos.';

  @override
  String get coachRoadTestBring2 =>
      'Diário de direção impresso e assinado (exporte o PDF em Diário ou Ajustes).';

  @override
  String get coachRoadTestBring3 =>
      'Acompanhante habilitado (21+ anos com 1+ ano de carteira) e sua licença.';

  @override
  String get coachRoadTestBring4 =>
      'Registro atual do veículo e comprovante de seguro.';

  @override
  String get coachRoadTestVehicleHeading =>
      'Checagem do veículo (inspecionado antes de iniciar)';

  @override
  String get coachRoadTestVehicle1 =>
      'Luzes de freio, setas, faróis, buzina e limpadores funcionando.';

  @override
  String get coachRoadTestVehicle2 =>
      'Inspeção válida, para-brisa sem trincas na visão e pneus em bom estado.';

  @override
  String get coachRoadTestVehicle3 =>
      'Freio de emergência acessível no centro (exigido em estados como MA).';

  @override
  String get coachRoadTestVehicle4 =>
      'Banco do passageiro limpo e painel sem luzes de alerta.';

  @override
  String get coachRoadTestFailHeading =>
      'Erros comuns de reprovação automática';

  @override
  String get coachRoadTestFail1 =>
      'Passar devagar pela placa de PARE sem parar completamente o carro.';

  @override
  String get coachRoadTestFail2 =>
      'Deixar de olhar por cima do ombro (ponto cego) ao mudar de faixa, entrar na via ou sair da vaga.';

  @override
  String get coachRoadTestFail3 =>
      'Não dar preferência a pedestres na faixa ou ao trânsito contrário ao virar à esquerda.';

  @override
  String get coachRoadTestFail4 =>
      'Exceder a velocidade em zona escolar/residencial ou bater no meio-fio ao estacionar.';

  @override
  String get settingsSectionProfile => 'Perfil';

  @override
  String get settingsSectionDrivingGoals => 'Direção e metas';

  @override
  String get settingsSectionBackupExport => 'Backup e exportação';

  @override
  String get settingsSectionAbout => 'Sobre';

  @override
  String get settingsSectionDangerZone => 'Zona de perigo';

  @override
  String get settingsYouSupervisor => 'Você (supervisor)';

  @override
  String get settingsLearner => 'Aprendiz';

  @override
  String get settingsRenameLearner => 'Renomear aprendiz';

  @override
  String get settingsAddAnotherLearner => 'Adicionar outro aprendiz';

  @override
  String get settingsDeleteLearnerMenu => 'Excluir aprendiz';

  @override
  String get settingsSwitchLearner => 'Trocar aprendiz';

  @override
  String get settingsState => 'Estado';

  @override
  String get settingsPermitIssueDate => 'Data da permissão';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Padrão do sistema';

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
  String get settingsNightStarts => 'Início do horário noturno';

  @override
  String get settingsNightEnds => 'Fim do horário noturno';

  @override
  String get settingsNightWindowHelper =>
      'Usa o relógio do aparelho (sem GPS) para dividir automaticamente minutos de dia e noite pelos horários de início e fim.';

  @override
  String get settingsPreDriveChecklist => 'Checagem pré-direção';

  @override
  String get settingsBackupSubtitle => 'Sessões, habilidades e conquistas';

  @override
  String settingsStateDmv(String stateName) {
    return 'DMV/RMV de $stateName';
  }

  @override
  String get settingsWebsiteGuide => 'Site e guia do usuário';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsCurriculumSources => 'Fontes do plano de ensino';

  @override
  String get settingsVersion => 'Versão';

  @override
  String settingsIndependentDisclaimer(String publisher) {
    return 'Aplicativo independente da $publisher. Sem vínculo com nenhum RMV ou DMV estadual.';
  }

  @override
  String get settingsWipeAllData => 'Apagar todos os dados';

  @override
  String get settingsEditTargetHoursTitle => 'Editar Meta de Horas';

  @override
  String get settingsTotalSupervisedHours => 'Horas Supervisionadas Totais';

  @override
  String get settingsNightDrivingHours => 'Horas de Direção Noturna';

  @override
  String get settingsEditLearnerNameTitle => 'Editar Nome do Aprendiz';

  @override
  String get settingsAddNewLearnerTitle => 'Adicionar Novo Aprendiz';

  @override
  String get settingsAddNewLearnerHint => 'ex.: Sofia';

  @override
  String get settingsDeleteLearnerTitle => 'Excluir Aprendiz?';

  @override
  String settingsDeleteLearnerBody(String name) {
    return 'Tem certeza de que deseja excluir \"$name\" e todos os registros de direção associados?';
  }

  @override
  String get settingsThisLearner => 'este aprendiz';

  @override
  String get settingsWipeDialogTitle => 'Apagar todos os dados?';

  @override
  String get settingsWipeDialogBody =>
      'Isso exclui permanentemente todos os aprendizes, sessões e progressos neste dispositivo. Não pode ser desfeito.';

  @override
  String get settingsWipeConfirmLabel => 'Digite APAGAR para confirmar';

  @override
  String get settingsWipeConfirmKeyword => 'APAGAR';

  @override
  String get settingsWipeButton => 'Apagar dados';

  @override
  String get settingsNoLearnerBackup =>
      'Nenhum perfil de aprendiz disponível para backup.';

  @override
  String get settingsSelectLearnerFirst =>
      'Selecione ou crie um perfil de aprendiz primeiro.';

  @override
  String settingsMergedBackup(int added, int updated, int evals) {
    return 'Backup mesclado: $added novas sessões, $updated atualizadas, $evals avaliações!';
  }

  @override
  String get settingsYourNameTitle => 'Seu nome';

  @override
  String get settingsNameLabel => 'Nome';

  @override
  String get settingsNameHint => 'ex.: Mãe, Pai ou nome completo';

  @override
  String get settingsInitialsLabel => 'Iniciais (para o diário em PDF)';

  @override
  String get settingsInitialsHint => 'ex.: JS';

  @override
  String get settingsNoLogsPdf => 'Não há sessões disponíveis para exportar.';

  @override
  String get settingsSearchStateHint => 'Buscar estado ou sigla (ex.: MA)';

  @override
  String get settingsNoMatchingStates => 'Nenhum estado encontrado';

  @override
  String get goalReachedBadge => 'META ALCANÇADA';

  @override
  String get goalReachedTitle => 'Todas as horas exigidas registradas';

  @override
  String goalReachedBodyWithNight(
    String learnerName,
    int totalHours,
    int nightHours,
    String stateName,
  ) {
    return '$learnerName concluiu as $totalHours horas (incluindo $nightHours horas noturnas) exigidas para $stateName. Tirem um momento para celebrar essa conquista juntos.';
  }

  @override
  String goalReachedBodyNoNight(
    String learnerName,
    int totalHours,
    String stateName,
  ) {
    return '$learnerName concluiu as $totalHours horas supervisionadas exigidas para $stateName. Tirem um momento para celebrar essa conquista juntos.';
  }

  @override
  String get goalReachedTotalLabel => 'Horas totais';

  @override
  String get goalReachedNightLabel => 'Horas noturnas';

  @override
  String get goalReachedDrivesLabel => 'Sessões registradas';

  @override
  String get goalReachedExportPdf => 'Exportar diário oficial em PDF';

  @override
  String get homeHoursCompleteReady =>
      'Horas exigidas concluídas · Exportar PDF';

  @override
  String homeTotalMetNightRemaining(String hours) {
    return 'Total concluído · faltam $hours h noturnas';
  }

  @override
  String roadmapNightRemainingLower(String hours) {
    return 'faltam $hours h noturnas';
  }

  @override
  String get pdfExportDialogTitle => 'Exportar diário imprimível';

  @override
  String get pdfExportLearnerNameLabel => 'Nome completo do aprendiz';

  @override
  String get pdfExportLearnerNameHelper =>
      'Confirme se corresponde ao nome na permissão de aprendizagem.';

  @override
  String get pdfExportIncludeInitialsTitle => 'Coluna em branco de iniciais';

  @override
  String pdfExportInitialsStateRequired(String stateName) {
    return 'Ativado por padrão para $stateName (iniciais ou assinatura por sessão).';
  }

  @override
  String pdfExportInitialsStateOptional(String stateName) {
    return 'Opcional — não exigido por sessão em $stateName.';
  }

  @override
  String get pdfExportEditReminder =>
      'Precisa corrigir uma data, duração ou condição? Você pode editar sessões individuais no Diário antes de exportar.';

  @override
  String get pdfExportConfirmButton => 'Exportar PDF';

  @override
  String get pdfExportPermitDateLabel =>
      'Data de emissão da permissão (opcional)';

  @override
  String get pdfExportPermitDateBlankHint =>
      'Deixar em branco para preencher após imprimir';

  @override
  String get pdfExportClearDateTooltip => 'Limpar data';

  @override
  String get activeDriveNotifChannelName => 'Cronômetro de sessão ativa';

  @override
  String get activeDriveNotifChannelDesc =>
      'Mostra um cronômetro ao vivo na barra de status e tela de bloqueio ao sair do app durante uma sessão ativa.';

  @override
  String get activeDriveNotifRunningTitle => 'Sessão ativa';

  @override
  String activeDriveNotifRunningBody(String appName) {
    return 'Cronômetro em andamento — toque para voltar ao $appName';
  }

  @override
  String get activeDriveNotifPausedTitle => 'Sessão pausada';

  @override
  String activeDriveNotifPausedBody(String time, String appName) {
    return 'Pausado em $time — toque para voltar ao $appName';
  }
}
