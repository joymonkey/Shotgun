import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../config/app_config.dart';
import '../config/road_type_options.dart';
import '../config/state_rules.dart';
import '../data/curriculum_data.dart';
import '../data/database_helper.dart';
import '../models/curriculum.dart';
import '../models/drive_log.dart';
import '../models/learner_profile.dart';
import '../providers/active_drive_provider.dart';
import '../providers/curriculum_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../utils/time_utils.dart';
import '../widgets/highway_progress_track.dart';
import '../widgets/license_plate_header.dart';
import 'active_drive_screen.dart';
import 'curriculum_hub_screen.dart';
import 'drive_log_detail_screen.dart';
import 'drive_log_list_screen.dart';
import 'manual_add_log_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int>? onSwitchTab;

  const HomeScreen({super.key, this.onSwitchTab});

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
      appBar: AppBar(
        title: Row(
          children: [
            Text(AppConfig.shortName.toUpperCase(),
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.4,
                )),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.cockpitElevated,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppTheme.hairlineBorder),
              ),
              child: const Text(
                'OFFLINE',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  color: AppTheme.interstateGreenBright,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: learner == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
              children: [
                if (activeDrive.isTracking) ...[
                  _buildActiveDriveBanner(context, activeDrive, provider, learner),
                  const SizedBox(height: 12),
                ],

                // License-Plate Learner Header
                LicensePlateHeader(
                  learner: learner,
                  stateCode: rules.stateCode,
                  onCustomizeVehicle: () => _openVehicleGarage(context, learner),
                ),
                const SizedBox(height: 14),

                // Hero Progress & Highway Lane Card
                _buildHeroProgressCard(
                  context,
                  provider,
                  curriculum,
                  rules,
                  learner,
                ),
                const SizedBox(height: 14),

                // Primary Cockpit Action Row
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ActiveDriveScreen(),
                            ),
                          );
                          if (context.mounted) {
                            provider.loadLearnerAndLogs(learner.learnerId);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: activeDrive.isTracking
                              ? AppTheme.halogenAmber
                              : AppTheme.interstateGreen,
                          foregroundColor: activeDrive.isTracking
                              ? AppTheme.asphaltDeep
                              : Colors.white,
                          minimumSize: const Size(0, 56),
                        ),
                        icon: Icon(
                          activeDrive.isTracking ? Icons.timer : Icons.play_arrow_rounded,
                          size: 26,
                        ),
                        label: Text(
                          activeDrive.isTracking ? 'RESUME DRIVE' : 'START DRIVE',
                          style: const TextStyle(
                            fontSize: 15.5,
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
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ManualAddLogScreen(
                                  learnerId: learner.learnerId),
                            ),
                          );
                          if (context.mounted) {
                            provider.loadLearnerAndLogs(learner.learnerId);
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 56),
                          backgroundColor: AppTheme.cockpitSurface,
                        ),
                        icon: const Icon(Icons.edit_calendar_outlined, size: 19),
                        label: const Text('Log Past'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // "Up Next in Coaching" Card
                _buildUpNextCoachingCard(context, curriculum),
                const SizedBox(height: 20),

                // Recent Drives Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('RECENT DRIVES', style: AppTheme.sectionLabelStyle),
                    TextButton(
                      onPressed: () {
                        if (onSwitchTab != null) {
                          onSwitchTab!(1);
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const DriveLogListScreen()),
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
                        logs.isEmpty ? 'Open Logbook' : 'View All (${logs.length})',
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                if (logs.isEmpty)
                  _buildEmptyLogsCard()
                else
                  ...logs.take(3).map(
                        (log) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _buildRecentLogCard(context, log),
                        ),
                      ),
              ],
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
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ActiveDriveScreen()),
          );
          if (context.mounted) {
            provider.loadLearnerAndLogs(learner.learnerId);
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
                          ? 'DRIVE PAUSED'
                          : 'ACTIVE DRIVE RUNNING',
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                        color: AppTheme.halogenAmber,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${activeDrive.formattedTime} elapsed — tap to open cockpit',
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
        : (nightHoursCurrent > 0 ? (nightHoursCurrent / 6.0).clamp(0.0, 1.0) : 0.0);

    final curriculumProgress = curriculum.getOverallProgress();
    final badgeCount = curriculum.badges.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('SUPERVISED HOURS',
                          style: AppTheme.sectionLabelStyle),
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            totalHoursCurrent.toStringAsFixed(1),
                            style: AppTheme.tabularStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            totalHoursReq > 0
                                ? '/ $totalHoursReq hrs'
                                : 'hrs logged',
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.interstateGreen.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppTheme.interstateGreen.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Text(
                    '${(totalProgress * 100).round()}%',
                    style: AppTheme.tabularStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.interstateGreenBright,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Custom Vector Highway Lane Progress Track
            HighwayProgressTrack(
              progress: totalProgress,
              vehicleId: learner.vehicleIconId,
              vehicleColorHex: learner.vehicleColorHex,
              onCustomizeTap: () => _openVehicleGarage(context, learner),
            ),
            const SizedBox(height: 6),
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Tap highway to customize vehicle',
                style: TextStyle(fontSize: 11, color: AppTheme.textMuted),
              ),
            ),

            const SizedBox(height: 14),
            const Divider(),
            const SizedBox(height: 14),

            // Dual Cockpit Sub-Gauges: Night Hours & Skills Mastery
            Row(
              children: [
                Expanded(
                  child: _buildSubGauge(
                    icon: Icons.nightlight_round,
                    iconColor: AppTheme.halogenAmber,
                    label: 'Night Hours',
                    valueText: nightHoursReq > 0
                        ? '${nightHoursCurrent.toStringAsFixed(1)} / $nightHoursReq h'
                        : '${nightHoursCurrent.toStringAsFixed(1)} h',
                    progress: nightProgress,
                    barColor: AppTheme.halogenAmber,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _buildSubGauge(
                    icon: Icons.emoji_events_outlined,
                    iconColor: AppTheme.interstateGreenBright,
                    label: 'Skills ($badgeCount/6)',
                    valueText: '${(curriculumProgress * 100).round()}%',
                    progress: curriculumProgress,
                    barColor: AppTheme.interstateGreenBright,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubGauge({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String valueText,
    required double progress,
    required Color barColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cockpitElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: iconColor),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            valueText,
            style: AppTheme.tabularStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 5,
              backgroundColor: AppTheme.asphaltDeep,
              color: barColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpNextCoachingCard(
      BuildContext context, CurriculumProvider curriculum) {
    final phase = curriculum.activeFocusPhase;
    final lesson = curriculum.activeFocusLesson;
    if (phase == null || lesson == null) return const SizedBox.shrink();

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        if (onSwitchTab != null) {
          onSwitchTab!(2);
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CurriculumHubScreen()),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cockpitSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.halogenAmber.withValues(alpha: 0.35),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb_outline,
                    size: 16, color: AppTheme.halogenAmber),
                const SizedBox(width: 6),
                Text(
                  'UP NEXT • PHASE ${phase.phaseNumber}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                    color: AppTheme.halogenAmber,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.arrow_forward_ios,
                    size: 13, color: AppTheme.textMuted),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Lesson ${lesson.lessonNumber}: ${lesson.title}',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              lesson.parentCoachingCue,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppTheme.textSecondary,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyLogsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: BoxDecoration(
        color: AppTheme.cockpitSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: const Column(
        children: [
          Icon(Icons.route_outlined, size: 36, color: AppTheme.textMuted),
          SizedBox(height: 10),
          Text(
            'No drives logged yet',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text(
            'Tap START DRIVE from the passenger seat to time a session and follow live coaching cues.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentLogCard(BuildContext context, DriveLog log) {
    final dateStr = DateFormat('EEE, MMM d').format(log.startTime);
    final totalMins = log.dayMinutes + log.nightMinutes;
    final roadLabel = formatRoadTypes(log.roadTypes);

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
              context
                  .read<DriveHoursProvider>()
                  .loadLearnerAndLogs(learner.learnerId);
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
                    const Text(
                      'DRIVE',
                      style: TextStyle(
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
                            'Day ${log.dayMinutes}m',
                            AppTheme.interstateGreenBright,
                          ),
                        if (log.nightMinutes > 0)
                          _miniTag(
                            'Night ${log.nightMinutes}m',
                            AppTheme.halogenAmber,
                          ),
                        if (roadLabel.isNotEmpty)
                          _miniTag(roadLabel, AppTheme.textSecondary)
                        else if (log.location.isNotEmpty)
                          _miniTag(log.location, AppTheme.textSecondary),
                      ],
                    ),
                    FutureBuilder<List<TaskEvaluation>>(
                      future: DatabaseHelper().getEvaluationsForDrive(log.logId),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        final evals = snapshot.data!;
                        final Map<String, List<TaskEvaluation>> byLesson = {};
                        for (final e in evals) {
                          final lesson = CurriculumData.getLessonForTask(e.taskId);
                          byLesson.putIfAbsent(lesson?.id ?? 'other', () => []).add(e);
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: byLesson.entries.map((entry) {
                              final lesson = CurriculumData.getLessonById(entry.key);
                              final label = lesson != null
                                  ? '${lesson.lessonNumber} ${lesson.displayShortTitle}'
                                  : 'Skills';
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
                                  ...entry.value.map((e) => Padding(
                                        padding: const EdgeInsets.only(right: 3),
                                        child: _buildSkillDot(e.rating),
                                      )),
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
              const Icon(Icons.chevron_right, color: AppTheme.textMuted, size: 20),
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
