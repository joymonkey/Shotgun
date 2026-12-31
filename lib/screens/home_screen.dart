import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../config/license_path.dart';
import '../config/road_type_options.dart';
import '../config/state_rules.dart';
import '../data/curriculum_data.dart';
import '../data/database_helper.dart';
import '../l10n/l10n_ext.dart';
import '../models/curriculum.dart';
import '../models/drive_log.dart';
import '../models/learner_profile.dart';
import '../providers/active_drive_provider.dart';
import '../providers/curriculum_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../services/pdf_export_service.dart';
import '../theme/app_theme.dart';
import '../utils/time_utils.dart';
import '../widgets/highway_progress_track.dart';
import '../widgets/hours_goal_celebration_sheet.dart';
import '../widgets/license_plate_header.dart';
import '../widgets/pre_drive_checklist_sheet.dart';
import '../widgets/shotgun_logo.dart';
import 'active_drive_screen.dart';
import 'curriculum_hub_screen.dart';
import 'drive_log_detail_screen.dart';
import 'drive_log_list_screen.dart';
import 'manual_add_log_screen.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<int>? onSwitchTab;

  const HomeScreen({super.key, this.onSwitchTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _arrivalTrigger = 0;

  void _openCoachSection(BuildContext context) {
    if (widget.onSwitchTab != null) {
      widget.onSwitchTab!(2);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CurriculumHubScreen()),
      );
    }
  }

  void _scheduleArrivalAnimationIfJustCompleted(
    bool wasCompleteBefore,
    DriveHoursProvider provider,
    StateRules rules,
  ) {
    final isCompleteNow = areRequiredHoursComplete(
      totalMinutes: provider.totalMinutes,
      nightMinutes: provider.totalNightMinutes,
      rules: rules,
    );
    if (!wasCompleteBefore && isCompleteNow && mounted) {
      Future.delayed(const Duration(milliseconds: 160), () {
        if (mounted) {
          setState(() => _arrivalTrigger++);
        }
      });
    }
  }

  Future<void> _exportPdfFromHome(BuildContext context) async {
    final provider = context.read<DriveHoursProvider>();
    final settings = context.read<SettingsProvider>();
    final learner = provider.currentLearner;
    final logs = provider.logs;
    if (learner == null || logs.isEmpty) return;
    await PdfExportService.exportLogsToPdf(
      learner: learner,
      logs: logs,
      context: context,
      stateRules: settings.activeStateRules,
      supervisors: provider.supervisors,
      isOfflineMode: settings.isOfflineMode,
    );
  }

  void _openVehicleGarage(BuildContext context, LearnerProfile learner) {
    final provider = context.read<DriveHoursProvider>();
    showVehicleGarageSheet(
      context: context,
      currentVehicleId: learner.vehicleIconId,
      currentColorHex: learner.vehicleColorHex,
      onSave: (vehicleId, colorHex) async {
        await provider.updateLearnerDetails(
          vehicleIconId: vehicleId,
          vehicleColorHex: colorHex,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DriveHoursProvider>();
    final activeDrive = context.watch<ActiveDriveProvider>();
    final settings = context.watch<SettingsProvider>();
    final curriculum = context.watch<CurriculumProvider>();
    final learner = provider.currentLearner;
    final rules = settings.activeStateRules;
    final logs = provider.logs;

    return Scaffold(
      body: SafeArea(
        child: learner == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                children: [
                  if (activeDrive.isTracking) ...[
                    _buildActiveDriveBanner(
                      context,
                      activeDrive,
                      provider,
                      learner,
                    ),
                    const SizedBox(height: 10),
                  ],

                  // License-Plate Learner Header
                  LicensePlateHeader(
                    learner: learner,
                    stateCode: rules.stateCode,
                    stateName: rules.stateName,
                    onCustomizeVehicle: () =>
                        _openVehicleGarage(context, learner),
                  ),
                  const SizedBox(height: 10),

                  // Hero Progress & Highway Lane Card
                  _buildHeroProgressCard(
                    context,
                    provider,
                    curriculum,
                    rules,
                    learner,
                  ),
                  const SizedBox(height: 10),

                  // Primary Cockpit Action Row
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            if (!activeDrive.isTracking) {
                              final proceed =
                                  await showPreDriveChecklistIfEnabled(context);
                              if (!proceed || !context.mounted) return;
                            }
                            final wasCompleteBefore = areRequiredHoursComplete(
                              totalMinutes: provider.totalMinutes,
                              nightMinutes: provider.totalNightMinutes,
                              rules: rules,
                            );
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ActiveDriveScreen(),
                              ),
                            );
                            if (context.mounted) {
                              await provider.loadLearnerAndLogs(
                                learner.learnerId,
                              );
                              _scheduleArrivalAnimationIfJustCompleted(
                                wasCompleteBefore,
                                provider,
                                rules,
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: activeDrive.isTracking
                                ? AppTheme.halogenAmber
                                : AppTheme.interstateGreen,
                            foregroundColor: activeDrive.isTracking
                                ? AppTheme.asphaltDeep
                                : Colors.white,
                            minimumSize: const Size(0, 48),
                          ),
                          icon: Icon(
                            activeDrive.isTracking
                                ? Icons.timer
                                : Icons.play_arrow_rounded,
                            size: 24,
                          ),
                          label: Text(
                            activeDrive.isTracking
                                ? context.l10n.homeResumeDrive
                                : context.l10n.homeStartDrive,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final wasCompleteBefore = areRequiredHoursComplete(
                              totalMinutes: provider.totalMinutes,
                              nightMinutes: provider.totalNightMinutes,
                              rules: rules,
                            );
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ManualAddLogScreen(
                                  learnerId: learner.learnerId,
                                ),
                              ),
                            );
                            if (context.mounted) {
                              await provider.loadLearnerAndLogs(
                                learner.learnerId,
                              );
                              _scheduleArrivalAnimationIfJustCompleted(
                                wasCompleteBefore,
                                provider,
                                rules,
                              );
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 48),
                            backgroundColor: AppTheme.cockpitSurface,
                          ),
                          icon: const StopwatchAddIcon(size: 20),
                          label: Text(context.l10n.homeLogPast),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // "Up Next in Coaching" Card
                  _buildUpNextCoachingCard(context, curriculum),
                  const SizedBox(height: 14),

                  // Recent Drives Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.l10n.homeRecentDrives,
                        style: AppTheme.sectionLabelStyle,
                      ),
                      TextButton(
                        onPressed: () {
                          if (widget.onSwitchTab != null) {
                            widget.onSwitchTab!(1);
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DriveLogListScreen(),
                              ),
                            );
                          }
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: AppTheme.interstateGreenBright,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          logs.isEmpty
                              ? context.l10n.homeOpenLogbook
                              : context.l10n.homeViewAll(logs.length),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  if (logs.isEmpty)
                    _buildEmptyLogsCard(context)
                  else
                    ...logs
                        .take(3)
                        .map(
                          (log) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _buildRecentLogCard(context, log),
                          ),
                        ),
                ],
              ),
      ),
    );
  }

  Widget _buildActiveDriveBanner(
    BuildContext context,
    ActiveDriveProvider activeDrive,
    DriveHoursProvider provider,
    LearnerProfile learner,
  ) {
    return Material(
      color: AppTheme.halogenAmber.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () async {
          final rules = context.read<SettingsProvider>().activeStateRules;
          final wasCompleteBefore = areRequiredHoursComplete(
            totalMinutes: provider.totalMinutes,
            nightMinutes: provider.totalNightMinutes,
            rules: rules,
          );
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ActiveDriveScreen()),
          );
          if (context.mounted) {
            await provider.loadLearnerAndLogs(learner.learnerId);
            _scheduleArrivalAnimationIfJustCompleted(
              wasCompleteBefore,
              provider,
              rules,
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppTheme.halogenAmber.withValues(alpha: 0.5),
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.directions_car, color: AppTheme.halogenAmber),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activeDrive.isPaused
                          ? context.l10n.homeDrivePaused
                          : context.l10n.homeActiveDriveRunning,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                        color: AppTheme.halogenAmber,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.l10n.homeElapsedTapToOpen(
                        activeDrive.formattedTime,
                      ),
                      style: AppTheme.tabularStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppTheme.halogenAmber),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroProgressCard(
    BuildContext context,
    DriveHoursProvider provider,
    CurriculumProvider curriculum,
    StateRules rules,
    LearnerProfile learner,
  ) {
    final totalHoursReq = rules.totalHoursRequired;
    final nightHoursReq = rules.nightHoursRequired;

    final totalHoursCurrent = provider.totalMinutes / 60;
    final nightHoursCurrent = provider.totalNightMinutes / 60;

    final totalProgress = totalHoursReq > 0
        ? (provider.totalMinutes / (totalHoursReq * 60)).clamp(0.0, 1.0)
        : 1.0;
    final nightProgress = nightHoursReq > 0
        ? (provider.totalNightMinutes / (nightHoursReq * 60)).clamp(0.0, 1.0)
        : (nightHoursCurrent > 0
              ? (nightHoursCurrent / 6.0).clamp(0.0, 1.0)
              : 0.0);

    final curriculumProgress = curriculum.getOverallProgress();
    final badgeCount = curriculum.badges.length;
    final isGoalComplete = areRequiredHoursComplete(
      totalMinutes: provider.totalMinutes,
      nightMinutes: provider.totalNightMinutes,
      rules: rules,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  context.l10n.homeSupervisedHours,
                  style: AppTheme.sectionLabelStyle,
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      TimeUtils.formatDecimalHours(provider.totalMinutes),
                      style: AppTheme.tabularStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      totalHoursReq > 0
                          ? context.l10n.homeOfTotalHrs(totalHoursReq)
                          : context.l10n.homeHrsLogged,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.interstateGreen.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.interstateGreen.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Text(
                    '${(totalProgress * 100).round()}%',
                    style: AppTheme.tabularStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.interstateGreenBright,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Custom Vector Highway Lane Progress Track
            HighwayProgressTrack(
              progress: totalProgress,
              vehicleId: learner.vehicleIconId,
              vehicleColorHex: learner.vehicleColorHex,
              isGoalComplete: isGoalComplete,
              arrivalTrigger: _arrivalTrigger,
              onCustomizeTap: () => _openVehicleGarage(context, learner),
            ),

            const SizedBox(height: 10),

            // Compact Dual Cockpit Sub-Gauges: Night Hours & Skills Mastery
            Row(
              children: [
                Expanded(
                  child: _buildSubGauge(
                    icon: Icons.nightlight_round,
                    iconColor: AppTheme.halogenAmber,
                    label: context.l10n.homeNightLabel,
                    valueText: nightHoursReq > 0
                        ? '${TimeUtils.formatDecimalHours(provider.totalNightMinutes)}/${nightHoursReq}h'
                        : '${TimeUtils.formatDecimalHours(provider.totalNightMinutes)}h',
                    progress: nightProgress,
                    barColor: AppTheme.halogenAmber,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildSubGauge(
                    icon: Icons.emoji_events_outlined,
                    iconColor: AppTheme.interstateGreenBright,
                    label: context.l10n.homeSkillsCount(badgeCount),
                    valueText: '${(curriculumProgress * 100).round()}%',
                    progress: curriculumProgress,
                    barColor: AppTheme.interstateGreenBright,
                    onTap: () => _openCoachSection(context),
                  ),
                ),
              ],
            ),
            ..._buildMilestoneStrip(
              context: context,
              rules: rules,
              learner: learner,
              logs: provider.logs,
              totalHoursCurrent: totalHoursCurrent,
              totalHoursReq: totalHoursReq,
              nightHoursCurrent: nightHoursCurrent,
              nightHoursReq: nightHoursReq,
              isGoalComplete: isGoalComplete,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMilestoneStrip({
    required BuildContext context,
    required StateRules rules,
    required LearnerProfile learner,
    required List<DriveLog> logs,
    required double totalHoursCurrent,
    required int totalHoursReq,
    required double nightHoursCurrent,
    required int nightHoursReq,
    required bool isGoalComplete,
  }) {
    final l10n = context.l10n;
    final localeTag = context.localeTag;
    final items = <(IconData, String, Color?, VoidCallback?)>[];

    // 1. Permit holding period eligibility date
    final holdingMonths = licensePathFor(rules.stateCode).holdingMonths;
    final permitDate = learner.permitIssueDate;
    if (permitDate != null && holdingMonths > 0) {
      final eligibleDate = DateTime(
        permitDate.year,
        permitDate.month + holdingMonths,
        permitDate.day,
      );
      if (eligibleDate.isAfter(DateTime.now())) {
        items.add((
          Icons.event_available_outlined,
          l10n.homeTestEligible(DateFormat.yMMMd(localeTag).format(eligibleDate)),
          null,
          null,
        ));
      } else {
        items.add((
          Icons.check_circle_outline,
          l10n.homePermitHoldComplete,
          AppTheme.interstateGreenBright,
          null,
        ));
      }
    }

    // 2. Completion status, remaining night hours, or weekly pace & ETA
    if (isGoalComplete) {
      items.add((
        Icons.verified_outlined,
        l10n.homeHoursCompleteReady,
        AppTheme.interstateGreenBright,
        () => _exportPdfFromHome(context),
      ));
    } else if (totalHoursReq > 0 &&
        totalHoursCurrent >= totalHoursReq &&
        nightHoursReq > 0 &&
        nightHoursCurrent < nightHoursReq) {
      final remainingNight = (nightHoursReq - nightHoursCurrent).clamp(0.01, 999.0);
      items.add((
        Icons.nightlight_round,
        l10n.homeTotalMetNightRemaining(TimeUtils.formatHoursNumber(remainingNight)),
        AppTheme.halogenAmber,
        null,
      ));
    } else if (totalHoursReq > 0 &&
        totalHoursCurrent < totalHoursReq &&
        logs.isNotEmpty) {
      final now = DateTime.now();
      final windowStart = now.subtract(const Duration(days: 28));
      final recentLogs =
          logs.where((l) => l.startTime.isAfter(windowStart)).toList();
      if (recentLogs.isNotEmpty) {
        final recentMinutes = recentLogs.fold<int>(
          0,
          (sum, l) => sum + l.dayMinutes + l.nightMinutes,
        );
        final earliest = recentLogs
            .map((l) => l.startTime)
            .reduce((a, b) => a.isBefore(b) ? a : b);
        final spanDays = now.difference(earliest).inDays.clamp(7, 28);
        final hrsPerWeek = (recentMinutes / 60.0) / (spanDays / 7.0);
        if (hrsPerWeek >= 0.25) {
          final remainingHours = totalHoursReq - totalHoursCurrent;
          final weeksLeft = remainingHours / hrsPerWeek;
          final projected = now.add(Duration(days: (weeksLeft * 7).round()));
          final paceText = l10n.homeHrsPerWeek(hrsPerWeek.toStringAsFixed(1));
          final etaText = weeksLeft <= 104
              ? l10n.homeEstDate(DateFormat.yMMM(localeTag).format(projected))
              : '';
          items.add((Icons.trending_up_rounded, '$paceText$etaText', null, null));
        }
      }
    }

    if (items.isEmpty) return const [];

    return [
      const SizedBox(height: 10),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isGoalComplete
              ? AppTheme.interstateGreen.withValues(alpha: 0.12)
              : AppTheme.asphaltDeep.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isGoalComplete
                ? AppTheme.interstateGreen.withValues(alpha: 0.45)
                : AppTheme.hairlineBorder,
          ),
        ),
        child: Wrap(
          spacing: 14,
          runSpacing: 6,
          children: [
            for (final item in items)
              GestureDetector(
                onTap: item.$4,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.$1,
                      size: 13.5,
                      color: item.$3 ?? AppTheme.textSecondary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      item.$2,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: item.$3 ?? AppTheme.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ];
  }

  Widget _buildSubGauge({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String valueText,
    required double progress,
    required Color barColor,
    VoidCallback? onTap,
  }) {
    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: onTap == null ? AppTheme.cockpitElevated : null,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 13.5, color: iconColor),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                valueText,
                style: AppTheme.tabularStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 4,
              backgroundColor: AppTheme.asphaltDeep,
              color: barColor,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return content;

    return Material(
      color: AppTheme.cockpitElevated,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: content,
      ),
    );
  }

  Widget _buildUpNextCoachingCard(
    BuildContext context,
    CurriculumProvider curriculum,
  ) {
    final locale = context.activeLocale;
    final phase = CurriculumData.getPhaseById(
          curriculum.activeFocusPhaseId,
          locale: locale,
        ) ??
        curriculum.activeFocusPhase;
    final lesson = CurriculumData.getLessonById(
          curriculum.activeFocusLessonId,
          locale: locale,
        ) ??
        curriculum.activeFocusLesson;
    if (phase == null || lesson == null) return const SizedBox.shrink();

    final unmastered = lesson.tasks
        .where((t) => curriculum.getHighestRatingForTask(t.id) < 2)
        .toList();
    final suggestedTasks = (unmastered.isNotEmpty ? unmastered : lesson.tasks)
        .take(2)
        .map((t) => t.title)
        .join(' · ');

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => _openCoachSection(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.cockpitSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppTheme.halogenAmber.withValues(alpha: 0.35),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const MutcdDiamondGlyph(
                  size: 16,
                  showSCurve: true,
                ),
                const SizedBox(width: 6),
                Text(
                  context.l10n.homePracticeTodayPhase(phase.phaseNumber),
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                    color: AppTheme.halogenAmber,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  color: AppTheme.textMuted,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              context.l10n.homeLessonTitle(lesson.lessonNumber, lesson.title),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            if (suggestedTasks.isNotEmpty) ...[
              const SizedBox(height: 3),
              Text(
                context.l10n.homeFocusPrefix(suggestedTasks),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyLogsCard(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: BoxDecoration(
        color: AppTheme.cockpitSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Column(
        children: [
          ShotgunLogo(
            size: 42,
            monochrome: true,
            monochromeColor: AppTheme.textMuted.withValues(alpha: 0.78),
            detail: ShotgunLogoDetail.compact,
          ),
          const SizedBox(height: 10),
          Text(
            l10n.homeNoDrivesTitle,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.homeNoDrivesSubtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentLogCard(BuildContext context, DriveLog log) {
    final l10n = context.l10n;
    final dateStr = DateFormat('EEE, MMM d', context.localeTag).format(log.startTime);
    final totalMins = log.dayMinutes + log.nightMinutes;
    final roadLabel = formatLocalizedRoadTypes(context, log.roadTypes);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DriveLogDetailScreen(log: log)),
          );
          if (context.mounted) {
            final learner = context.read<DriveHoursProvider>().currentLearner;
            if (learner != null) {
              context.read<DriveHoursProvider>().loadLearnerAndLogs(
                learner.learnerId,
              );
            }
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tabular Drive Number Plate Badge
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.cockpitElevated,
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: AppTheme.hairlineBorder),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.homeDriveBadgeLabel,
                      style: const TextStyle(
                        fontSize: 7.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    Text(
                      '#${log.driveNumber}',
                      style: AppTheme.tabularStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.interstateGreenBright,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            dateStr,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          TimeUtils.formatDuration(totalMins),
                          style: AppTheme.tabularStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (log.dayMinutes > 0)
                          _miniTag(
                            l10n.homeDayHours(
                              TimeUtils.formatDecimalHours(log.dayMinutes),
                            ),
                            AppTheme.interstateGreenBright,
                          ),
                        if (log.nightMinutes > 0)
                          _miniTag(
                            l10n.homeNightHours(
                              TimeUtils.formatDecimalHours(log.nightMinutes),
                            ),
                            AppTheme.halogenAmber,
                          ),
                        if (roadLabel.isNotEmpty)
                          _miniTag(roadLabel, AppTheme.textSecondary)
                        else if (log.location.isNotEmpty)
                          _miniTag(log.location, AppTheme.textSecondary),
                      ],
                    ),
                    FutureBuilder<List<TaskEvaluation>>(
                      future: DatabaseHelper().getEvaluationsForDrive(
                        log.logId,
                      ),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        final evals = snapshot.data!;
                        final locale = context.activeLocale;
                        final Map<String, List<TaskEvaluation>> byLesson = {};
                        for (final e in evals) {
                          final lesson = CurriculumData.getLessonForTask(
                            e.taskId,
                            locale: locale,
                          );
                          byLesson
                              .putIfAbsent(lesson?.id ?? 'other', () => [])
                              .add(e);
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: byLesson.entries.map((entry) {
                              final lesson = CurriculumData.getLessonById(
                                entry.key,
                                locale: locale,
                              );
                              final label = lesson != null
                                  ? '${lesson.lessonNumber} ${lesson.displayShortTitle}'
                                  : l10n.commonSkills;
                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '$label ',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppTheme.textSecondary,
                                    ),
                                  ),
                                  ...entry.value.map(
                                    (e) => Padding(
                                      padding: const EdgeInsets.only(right: 3),
                                      child: _buildSkillDot(e.rating),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right,
                color: AppTheme.textMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: color,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildSkillDot(int rating) {
    final Color color = switch (rating) {
      3 => AppTheme.interstateGreenBright,
      2 => AppTheme.plateBlue,
      _ => AppTheme.halogenAmber,
    };
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
