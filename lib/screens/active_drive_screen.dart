import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/active_drive_provider.dart';
import '../providers/curriculum_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../data/curriculum_data.dart';
import '../l10n/l10n_ext.dart';
import '../models/curriculum.dart';
import '../theme/app_theme.dart';
import '../utils/time_utils.dart';
import 'drive_summary_screen.dart';

class ActiveDriveScreen extends StatefulWidget {
  const ActiveDriveScreen({super.key});

  @override
  State<ActiveDriveScreen> createState() => _ActiveDriveScreenState();
}

class _ActiveDriveScreenState extends State<ActiveDriveScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _timerCardKey = GlobalKey();
  bool _showCompactTimerBar = false;
  bool _isCoachingCueExpanded = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final learnerId = context.read<DriveHoursProvider>().currentLearner?.learnerId;
      context.read<ActiveDriveProvider>().startTracking(learnerId: learnerId);
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    double threshold = 90.0;
    final renderBox =
        _timerCardKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null && renderBox.hasSize) {
      threshold = (renderBox.size.height * 0.42).clamp(72.0, 110.0);
    }
    final shouldShow =
        _scrollController.hasClients && _scrollController.offset > threshold;
    if (shouldShow != _showCompactTimerBar) {
      setState(() => _showCompactTimerBar = shouldShow);
    }
  }

  Future<bool> _onWillPop() async {
    final trackingProvider = context.read<ActiveDriveProvider>();
    if (trackingProvider.isTracking) {
      bool? shouldStop;

      if (trackingProvider.elapsedSeconds < 300) {
        final l10n = context.l10n;
        final action = await showDialog<String>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.activeDriveShortSessionTitle),
            content: Text(l10n.activeDriveShortSessionBody),
            actions: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop('log'),
                    child: Text(l10n.activeDriveLogTime),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    onPressed: () => Navigator.of(context).pop('cancel'),
                    child: Text(l10n.activeDriveContinue),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: const BorderSide(color: Colors.redAccent),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    onPressed: () => Navigator.of(context).pop('disregard'),
                    child: Text(l10n.activeDriveDisregard),
                  ),
                ],
              ),
            ],
          ),
        );

        if (action == 'cancel' || action == null) return false;

        if (action == 'disregard') {
          await trackingProvider.discardTracking();
          if (mounted) {
            context.read<CurriculumProvider>().clearInDriveEvaluations();
          }
          return true;
        }

        if (action == 'log') {
          shouldStop = true;
        }
      } else {
        final l10n = context.l10n;
        shouldStop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.activeDriveStopTitle),
            content: Text(l10n.activeDriveStopBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(l10n.commonCancel),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(l10n.commonStop),
              ),
            ],
          ),
        );
      }

      if (shouldStop == true && mounted) {
        final wasPaused = trackingProvider.isPaused;
        if (!wasPaused) {
          await trackingProvider.pauseTracking();
        }
        final result = trackingProvider.snapshotCurrentDrive();
        if (result != null && mounted) {
          final evaluations = Map<String, int>.from(
              context.read<CurriculumProvider>().activeDriveEvaluations);
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DriveSummaryScreen(
                startTime: result.startTime,
                endTime: result.endTime,
                durationMinutes: result.durationMinutes,
                initialEvaluations: evaluations,
              ),
            ),
          );
          if (mounted && trackingProvider.isTracking && !wasPaused) {
            await trackingProvider.resumeTracking();
          }
        }
        return false;
      }
      return false;
    }
    return true;
  }

  void _showCurriculumBrowser(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade600,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.l10n.activeDriveCurriculumTitle,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    padding: EdgeInsets.fromLTRB(
                      16,
                      16,
                      16,
                      16 + MediaQuery.paddingOf(context).bottom,
                    ),
                    itemCount: CurriculumData.phasesForLocale(context.activeLocale).length,
                    itemBuilder: (context, phaseIdx) {
                      final phase = CurriculumData.phasesForLocale(context.activeLocale)[phaseIdx];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ExpansionTile(
                          initiallyExpanded: phase.id ==
                              context
                                  .read<CurriculumProvider>()
                                  .activeFocusPhaseId,
                          leading: CircleAvatar(
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.2),
                            child: Text(
                              'P${phase.phaseNumber}',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            phase.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          subtitle: Text(
                            context.l10n.coachPhaseTargetHours(
                              phase.targetHoursMin,
                              phase.targetHoursMax,
                              phase.environment,
                            ),
                            style: const TextStyle(fontSize: 12),
                          ),
                          children: phase.lessons.map((lesson) {
                            final isCurrent = lesson.id ==
                                context
                                    .watch<CurriculumProvider>()
                                    .activeFocusLessonId;
                            return Container(
                              color: isCurrent
                                  ? Theme.of(context)
                                      .colorScheme
                                      .primary
                                      .withValues(alpha: 0.1)
                                  : null,
                              child: ListTile(
                                leading: Icon(
                                  isCurrent
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_off,
                                  color: isCurrent
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.grey,
                                ),
                                title: Text(
                                  context.l10n.homeLessonTitle(
                                    lesson.lessonNumber,
                                    lesson.title,
                                  ),
                                  style: TextStyle(
                                    fontWeight: isCurrent
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                subtitle: Text(
                                  context.l10n.activeDriveTaskCount(
                                    lesson.tasks.length,
                                  ),
                                  style: const TextStyle(fontSize: 12),
                                ),
                                trailing: isCurrent
                                    ? Chip(
                                        label: Text(context.l10n.commonActive,
                                            style: const TextStyle(fontSize: 11)),
                                        padding: EdgeInsets.zero,
                                      )
                                    : null,
                                onTap: () {
                                  context
                                      .read<CurriculumProvider>()
                                      .setActiveFocus(phase.id, lesson.id);
                                  Navigator.pop(context);
                                },
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.activeLocale;
    final curriculumProvider = context.watch<CurriculumProvider>();
    final activePhase = CurriculumData.getPhaseById(
          curriculumProvider.activeFocusPhaseId,
          locale: locale,
        ) ??
        curriculumProvider.activeFocusPhase;
    final activeLesson = CurriculumData.getLessonById(
          curriculumProvider.activeFocusLessonId,
          locale: locale,
        ) ??
        curriculumProvider.activeFocusLesson;
    final activeEvals = curriculumProvider.activeDriveEvaluations;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.activeDriveTitle),
          centerTitle: true,
          automaticallyImplyLeading: false,
          actions: [
            Consumer<ActiveDriveProvider>(
              builder: (context, trackingProvider, _) {
                final l10n = context.l10n;
                final keepAwake = trackingProvider.keepScreenAwake;
                return IconButton(
                  icon: Icon(
                    keepAwake ? Icons.brightness_high : Icons.brightness_low_outlined,
                    color: keepAwake ? Colors.amberAccent : null,
                  ),
                  tooltip: keepAwake
                      ? l10n.activeDriveKeepAwakeOn
                      : l10n.activeDriveKeepAwakeOff,
                  onPressed: () {
                    trackingProvider.setKeepScreenAwake(!keepAwake);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          !keepAwake
                              ? l10n.activeDriveKeepAwakeEnabledMsg
                              : l10n.activeDriveKeepAwakeDisabledMsg,
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.menu_book),
              tooltip: context.l10n.activeDriveBrowseCurriculumTooltip,
              onPressed: () => _showCurriculumBrowser(context),
            ),
          ],
        ),
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Timer & Controls Card
                    KeyedSubtree(
                      key: _timerCardKey,
                      child: _buildTimerCard(context),
                    ),
                    const SizedBox(height: 16),

                    // In-Drive Curriculum Assistant Header
                    if (activePhase != null && activeLesson != null) ...[
                      _buildCurriculumAssistantHeader(
                          context, curriculumProvider, activePhase, activeLesson),
                      const SizedBox(height: 12),

                      // Parent Coaching Cue Card
                      _buildCoachingCueCard(
                          context, activeLesson.parentCoachingCue),
                      const SizedBox(height: 16),

                      // Lesson Tasks & Micro-Skills with 1-Tap Evaluation
                      _buildTasksSection(
                          context, curriculumProvider, activeLesson, activeEvals),
                      const SizedBox(height: 16),
                    ],

                    // Action to browse full curriculum
                    OutlinedButton.icon(
                      onPressed: () => _showCurriculumBrowser(context),
                      icon: const Icon(Icons.list_alt),
                      label: Text(context.l10n.activeDriveBrowseAllButton),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  ignoring: !_showCompactTimerBar,
                  child: AnimatedSlide(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    offset: _showCompactTimerBar
                        ? Offset.zero
                        : const Offset(0, -1),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 180),
                      opacity: _showCompactTimerBar ? 1.0 : 0.0,
                      child: _buildCompactTimerBar(context),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompactTimerBar(BuildContext context) {
    final l10n = context.l10n;
    return Material(
      color: AppTheme.cockpitSurface,
      elevation: 4,
      shadowColor: Colors.black54,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppTheme.hairlineBorder),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Consumer<ActiveDriveProvider>(
          builder: (context, trackingProvider, _) {
            final isPaused = trackingProvider.isPaused;
            return Row(
              children: [
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      if (_scrollController.hasClients) {
                        _scrollController.animateTo(
                          0,
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                        );
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 6,
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          trackingProvider.formattedTime,
                          style: AppTheme.tabularStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            color: isPaused
                                ? AppTheme.halogenAmber
                                : AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  flex: 0,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 118),
                    child: OutlinedButton.icon(
                      icon: Icon(
                        isPaused ? Icons.play_arrow : Icons.pause,
                        size: 18,
                      ),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          isPaused
                              ? l10n.activeDriveResume
                              : l10n.activeDrivePause,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: isPaused
                            ? AppTheme.interstateGreenBright
                            : AppTheme.halogenAmber,
                        side: BorderSide(
                          color: isPaused
                              ? AppTheme.interstateGreenBright
                              : AppTheme.halogenAmber,
                        ),
                        minimumSize: const Size(0, 38),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 0,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => trackingProvider.togglePause(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  flex: 0,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 108),
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.stop_rounded, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          l10n.activeDriveStopButton,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.plateRed,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 38),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 0,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final shouldPop = await _onWillPop();
                        if (shouldPop && context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTimerCard(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final isCurrentlyNight = TimeUtils.isNightTime(
      DateTime.now(),
      settings.nightTimeStart,
      settings.nightTimeEnd,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 18.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.speed,
                        size: 18, color: AppTheme.interstateGreenBright),
                    const SizedBox(width: 6),
                    Text(context.l10n.activeDriveTimeLabel,
                        style: AppTheme.sectionLabelStyle),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: (isCurrentlyNight
                            ? AppTheme.halogenAmber
                            : AppTheme.interstateGreen)
                        .withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: (isCurrentlyNight
                              ? AppTheme.halogenAmber
                              : AppTheme.interstateGreenBright)
                          .withValues(alpha: 0.45),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isCurrentlyNight
                            ? Icons.nightlight_round
                            : Icons.wb_sunny_outlined,
                        size: 13,
                        color: isCurrentlyNight
                            ? AppTheme.halogenAmber
                            : AppTheme.interstateGreenBright,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isCurrentlyNight
                            ? context.l10n.activeDriveNightBadge
                            : context.l10n.activeDriveDayBadge,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                          color: isCurrentlyNight
                              ? AppTheme.halogenAmber
                              : AppTheme.interstateGreenBright,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Consumer<ActiveDriveProvider>(
              builder: (context, trackingProvider, child) {
                final isPaused = trackingProvider.isPaused;
                return Column(
                  children: [
                    Text(
                      trackingProvider.formattedTime,
                      style: AppTheme.tabularStyle(
                        fontSize: 54,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.0,
                        color: isPaused
                            ? AppTheme.halogenAmber
                            : AppTheme.textPrimary,
                      ),
                    ),
                    if (isPaused)
                      Padding(
                        padding: const EdgeInsets.only(top: 2.0),
                        child: Text(
                          context.l10n.activeDrivePaused,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                            color: AppTheme.halogenAmber,
                          ),
                        ),
                      ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: Icon(
                                isPaused ? Icons.play_arrow : Icons.pause),
                            label: Text(
                              isPaused
                                  ? context.l10n.activeDriveResume
                                  : context.l10n.activeDrivePause,
                              style: const TextStyle(
                                  fontSize: 14.5, fontWeight: FontWeight.w800),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: isPaused
                                  ? AppTheme.interstateGreenBright
                                  : AppTheme.halogenAmber,
                              side: BorderSide(
                                color: isPaused
                                    ? AppTheme.interstateGreenBright
                                    : AppTheme.halogenAmber,
                              ),
                              minimumSize: const Size(0, 48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () => trackingProvider.togglePause(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.stop_rounded),
                            label: Text(
                              context.l10n.activeDriveStopButton,
                              style: const TextStyle(
                                  fontSize: 14.5, fontWeight: FontWeight.w800),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.plateRed,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(0, 48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () async {
                              final shouldPop = await _onWillPop();
                              if (shouldPop && context.mounted) {
                                Navigator.of(context).pop();
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurriculumAssistantHeader(
    BuildContext context,
    CurriculumProvider provider,
    CurriculumPhase phase,
    CurriculumLesson lesson,
  ) {
    final allPhases = CurriculumData.phasesForLocale(context.activeLocale);
    final orderedLessons = <(CurriculumPhase, CurriculumLesson)>[
      for (final p in allPhases)
        for (final l in p.lessons) (p, l),
    ];
    final currentIdx =
        orderedLessons.indexWhere((pair) => pair.$2.id == lesson.id);

    void navigateTo((CurriculumPhase, CurriculumLesson) target) {
      final (targetPhase, targetLesson) = target;
      provider.setActiveFocus(targetPhase.id, targetLesson.id);
      if (targetPhase.id != phase.id) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                context.l10n.activeDrivePhaseHeader(
                  targetPhase.phaseNumber,
                  targetPhase.title,
                ),
              ),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
            ),
          );
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              context.l10n.activeDrivePhaseHeader(
                phase.phaseNumber,
                phase.title.toUpperCase(),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left, size: 28),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                onPressed: currentIdx > 0
                    ? () => navigateTo(orderedLessons[currentIdx - 1])
                    : null,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  context.l10n.homeLessonTitle(
                    lesson.lessonNumber,
                    lesson.displayShortTitle,
                  ),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                icon: const Icon(Icons.chevron_right, size: 28),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                onPressed:
                    currentIdx >= 0 && currentIdx < orderedLessons.length - 1
                        ? () => navigateTo(orderedLessons[currentIdx + 1])
                        : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCoachingCueCard(BuildContext context, String coachingCue) {
    return InkWell(
      onTap: () {
        setState(() {
          _isCoachingCueExpanded = !_isCoachingCueExpanded;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.amber.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.amber.withValues(alpha: 0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb_outline, color: Colors.amberAccent, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    context.l10n.activeDriveCoachingCueHeader,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.amberAccent,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Icon(
                  _isCoachingCueExpanded
                      ? Icons.expand_less
                      : Icons.expand_more,
                  color: Colors.amberAccent,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              coachingCue,
              maxLines: _isCoachingCueExpanded ? 10 : 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                height: 1.35,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksSection(
    BuildContext context,
    CurriculumProvider provider,
    CurriculumLesson lesson,
    Map<String, int> activeEvals,
  ) {
    final markedCount = activeEvals.keys
        .where((k) => lesson.tasks.any((t) => t.id == k))
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.activeDriveTasksForLesson(lesson.lessonNumber),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            Text(
              context.l10n.activeDriveTasksMarked(
                markedCount,
                lesson.tasks.length,
              ),
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...lesson.tasks.map((task) {
          final selectedRating = activeEvals[task.id];
          return _buildTaskCard(
              context, provider, task, lesson.rubric, selectedRating);
        }),
      ],
    );
  }

  Widget _buildTaskCard(
    BuildContext context,
    CurriculumProvider provider,
    CurriculumTask task,
    CurriculumRubric rubric,
    int? selectedRating,
  ) {
    final taskProgress = provider.getTaskProgress(task.id);
    final highestRating = taskProgress.highestRating;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: selectedRating != null ? 3 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selectedRating != null
              ? _getColorForRating(selectedRating).withValues(alpha: 0.6)
              : Colors.white10,
          width: selectedRating != null ? 1.5 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: selectedRating != null
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
                if (highestRating > 0) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getColorForRating(highestRating)
                          .withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: _getColorForRating(highestRating)
                            .withValues(alpha: 0.5),
                      ),
                    ),
                    child: Icon(
                      _getIconForRating(highestRating),
                      size: 13,
                      color: _getColorForRating(highestRating),
                    ),
                  ),
                ],
                IconButton(
                  icon: const Icon(Icons.info_outline, size: 18),
                  padding: const EdgeInsets.only(left: 6),
                  constraints: const BoxConstraints(),
                  color: Colors.grey.shade400,
                  tooltip: context.l10n.activeDriveViewRubricTooltip,
                  onPressed: () {
                    _showRubricDialog(context, task, rubric);
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            // 1-Tap Skill Rating Buttons
            Row(
              children: [
                _buildRatingButton(
                  context,
                  rating: 1,
                  icon: Icons.warning_amber_rounded,
                  label: context.l10n.ratingNeedsHelp,
                  isSelected: selectedRating == 1,
                  color: Colors.orangeAccent,
                  onTap: () {
                    if (selectedRating == 1) {
                      provider.setInDriveEvaluation(task.id, 0);
                    } else {
                      provider.setInDriveEvaluation(task.id, 1);
                    }
                  },
                ),
                const SizedBox(width: 8),
                _buildRatingButton(
                  context,
                  rating: 2,
                  icon: Icons.thumb_up_alt_outlined,
                  label: context.l10n.ratingProficient,
                  isSelected: selectedRating == 2,
                  color: Colors.lightBlueAccent,
                  onTap: () {
                    if (selectedRating == 2) {
                      provider.setInDriveEvaluation(task.id, 0);
                    } else {
                      provider.setInDriveEvaluation(task.id, 2);
                    }
                  },
                ),
                const SizedBox(width: 8),
                _buildRatingButton(
                  context,
                  rating: 3,
                  icon: Icons.check_circle_outline,
                  label: context.l10n.ratingIndependent,
                  isSelected: selectedRating == 3,
                  color: Colors.greenAccent,
                  onTap: () {
                    if (selectedRating == 3) {
                      provider.setInDriveEvaluation(task.id, 0);
                    } else {
                      provider.setInDriveEvaluation(task.id, 3);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingButton(
    BuildContext context, {
    required int rating,
    required IconData icon,
    required String label,
    required bool isSelected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: isSelected
                ? color.withValues(alpha: 0.28)
                : Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? color : Colors.white12,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 13,
                color: isSelected ? color : Colors.grey.shade400,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? color : Colors.grey.shade400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColorForRating(int rating) {
    switch (rating) {
      case 1:
        return Colors.orangeAccent;
      case 2:
        return Colors.lightBlueAccent;
      case 3:
        return Colors.greenAccent;
      default:
        return Colors.grey;
    }
  }

  IconData _getIconForRating(int rating) {
    switch (rating) {
      case 1:
        return Icons.warning_amber_rounded;
      case 2:
        return Icons.thumb_up_alt_outlined;
      case 3:
        return Icons.check_circle_outline;
      default:
        return Icons.circle_outlined;
    }
  }

  void _showRubricDialog(
      BuildContext context, CurriculumTask task, CurriculumRubric rubric) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(task.title),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                task.description,
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 16),
              Text(l10n.activeDriveEvaluationRubric,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildRubricItem(1, l10n.ratingNeedsHelp, rubric.level1Description,
                  Icons.warning_amber_rounded, Colors.orangeAccent),
              const SizedBox(height: 8),
              _buildRubricItem(2, l10n.ratingProficient, rubric.level2Description,
                  Icons.thumb_up_alt_outlined, Colors.lightBlueAccent),
              const SizedBox(height: 8),
              _buildRubricItem(3, l10n.ratingIndependent, rubric.level3Description,
                  Icons.check_circle_outline, Colors.greenAccent),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.commonClose),
          ),
        ],
      ),
    );
  }

  Widget _buildRubricItem(
      int level, String name, String description, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            '$name: ',
            style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 13),
          ),
          Expanded(
            child: Text(description, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
