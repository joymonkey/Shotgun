import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/active_drive_provider.dart';
import '../providers/curriculum_provider.dart';
import '../models/drive_log.dart';
import '../models/curriculum.dart';
import '../data/database_helper.dart';
import '../data/curriculum_data.dart';
import 'active_drive_screen.dart';
import 'curriculum_hub_screen.dart';
import 'settings_screen.dart';
import 'manual_add_log_screen.dart';
import 'drive_log_list_screen.dart';
import 'drive_log_detail_screen.dart';
import '../providers/settings_provider.dart';
import '../config/state_rules.dart';
import '../config/app_config.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
        title: Text(learner != null ? "${learner.name}'s Log" : AppConfig.shortName),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          )
        ],
      ),
      body: learner == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (activeDrive.isTracking) ...[
                    Material(
                      color: Colors.amber.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ActiveDriveScreen(),
                            ),
                          );
                          if (context.mounted) {
                            provider.loadLearnerAndLogs(learner.learnerId);
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          child: Row(
                            children: [
                              const Icon(Icons.directions_car,
                                  color: Colors.amberAccent),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  activeDrive.isPaused
                                      ? 'Drive Paused (${activeDrive.formattedTime}) — Tap to Resume'
                                      : 'Active Drive (${activeDrive.formattedTime}) — Tap to Return',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.amberAccent,
                                  ),
                                ),
                              ),
                              const Icon(Icons.chevron_right,
                                  color: Colors.amberAccent),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  _buildCombinedProgressCard(context, provider, curriculum, rules),
                  const SizedBox(height: 16),
                  
                  // Recent Logs Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Recent Logs', style: Theme.of(context).textTheme.titleLarge),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const DriveLogListScreen()),
                          );
                        },
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  Expanded(
                    child: logs.isEmpty
                        ? const Center(child: Text('No logs yet. Start driving!'))
                        : ListView.separated(
                            itemCount: logs.length > 3 ? 3 : logs.length,
                            separatorBuilder: (context, index) => const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final log = logs[index];
                              return _buildRecentLogTile(context, log);
                            },
                          ),
                  ),
                  
                  // Action Buttons
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ManualAddLogScreen(learnerId: learner.learnerId),
                          ),
                        );
                        if (context.mounted) provider.loadLearnerAndLogs(learner.learnerId);
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Manually Add Log'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ActiveDriveScreen(),
                        ),
                      );
                      if (context.mounted) provider.loadLearnerAndLogs(learner.learnerId);
                    },
                    icon: Icon(
                      activeDrive.isTracking ? Icons.timer : Icons.play_arrow,
                      size: 28,
                    ),
                    label: Text(
                      activeDrive.isTracking ? 'RESUME ACTIVE DRIVE' : 'START DRIVE',
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CurriculumHubScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.menu_book),
                    label: const Text('Curriculum & Skill Mastery'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: Theme.of(context).primaryColor),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCombinedProgressCard(
    BuildContext context,
    DriveHoursProvider provider,
    CurriculumProvider curriculum,
    StateRules rules,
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
        : (nightHoursCurrent > 0 ? 1.0 : 0.0);

    final curriculumProgress = curriculum.getOverallProgress();
    final badgeCount = curriculum.badges.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Driving Progress', style: Theme.of(context).textTheme.titleLarge),
                if (badgeCount > 0)
                  Row(
                    children: [
                      const Icon(Icons.emoji_events, size: 18, color: Colors.amberAccent),
                      const SizedBox(width: 4),
                      Text(
                        '$badgeCount / 6 Badges',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.amberAccent,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Total Hours
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Hours', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  totalHoursReq > 0
                      ? '${totalHoursCurrent.toStringAsFixed(1)} / $totalHoursReq hrs'
                      : '${totalHoursCurrent.toStringAsFixed(1)} hrs (No min)',
                ),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: totalProgress,
              minHeight: 8,
              backgroundColor: Colors.grey.shade800,
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(4),
            ),
            
            const SizedBox(height: 14),
            
            // Night Hours
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Night Hours', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  nightHoursReq > 0
                      ? '${nightHoursCurrent.toStringAsFixed(1)} / $nightHoursReq hrs'
                      : '${nightHoursCurrent.toStringAsFixed(1)} hrs (Optional)',
                ),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: nightProgress,
              minHeight: 8,
              backgroundColor: Colors.grey.shade800,
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(4),
            ),

            const SizedBox(height: 14),

            // Curriculum & Skills Progress
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Skills Mastery', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('${(curriculumProgress * 100).toInt()}% Mastered'),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: curriculumProgress,
              minHeight: 8,
              backgroundColor: Colors.grey.shade800,
              color: Colors.amberAccent,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentLogTile(BuildContext context, DriveLog log) {
    final dateStr = DateFormat('EEE, MMM d').format(log.startTime);
    final totalMins = log.dayMinutes + log.nightMinutes;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 18,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Text(
          '${log.driveNumber}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ),
      title: Text(
        dateStr,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$totalMins mins • ${log.dayMinutes > 0 ? "Day" : "Night"}${log.location.isNotEmpty ? " • ${log.location}" : ""}',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
          ),
          FutureBuilder<List<TaskEvaluation>>(
            future: DatabaseHelper().getEvaluationsForDrive(log.logId),
            builder: (context, snapshot) {
              if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                final evals = snapshot.data!;
                // Group evaluations by lesson
                final Map<String, List<TaskEvaluation>> evalsByLesson = {};
                for (final e in evals) {
                  final lesson = CurriculumData.getLessonForTask(e.taskId);
                  final lessonKey = lesson?.id ?? 'other';
                  evalsByLesson.putIfAbsent(lessonKey, () => []).add(e);
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: evalsByLesson.entries.map((entry) {
                      final lesson = CurriculumData.getLessonById(entry.key);
                      final lessonLabel = lesson != null
                          ? '${lesson.lessonNumber} ${lesson.displayShortTitle}'
                          : 'Skills';

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4.0),
                        child: Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 4,
                          runSpacing: 4,
                          children: [
                            Text(
                              '$lessonLabel: ',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white70,
                              ),
                            ),
                            ...entry.value
                                .map((e) => _buildSkillPill(e.rating)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DriveLogDetailScreen(log: log),
          ),
        );
        if (context.mounted) {
          final learner = context.read<DriveHoursProvider>().currentLearner;
          if (learner != null) {
            context.read<DriveHoursProvider>().loadLearnerAndLogs(learner.learnerId);
          }
        }
      },
    );
  }

  Widget _buildSkillPill(int rating) {
    final Color color;
    final IconData icon;
    switch (rating) {
      case 3:
        color = Colors.greenAccent;
        icon = Icons.check_circle_outline;
        break;
      case 2:
        color = Colors.lightBlueAccent;
        icon = Icons.thumb_up_alt_outlined;
        break;
      case 1:
      default:
        color = Colors.orangeAccent;
        icon = Icons.warning_amber_rounded;
        break;
    }
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Icon(
        icon,
        size: 13,
        color: color,
      ),
    );
  }
}
