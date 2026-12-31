import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/drive_log.dart';
import '../models/curriculum.dart';
import '../data/database_helper.dart';
import '../data/curriculum_data.dart';
import '../config/weather_options.dart';
import '../config/road_type_options.dart';
import '../l10n/l10n_ext.dart';
import '../providers/drive_hours_provider.dart';
import '../utils/time_utils.dart';
import 'manual_add_log_screen.dart';

class DriveLogDetailScreen extends StatefulWidget {
  final DriveLog log;

  const DriveLogDetailScreen({
    super.key,
    required this.log,
  });

  @override
  State<DriveLogDetailScreen> createState() => _DriveLogDetailScreenState();
}

class _DriveLogDetailScreenState extends State<DriveLogDetailScreen> {
  late DriveLog _currentLog;

  @override
  void initState() {
    super.initState();
    _currentLog = widget.log;
  }

  Future<void> _refreshLog() async {
    final updated = await DatabaseHelper().getDriveLogById(_currentLog.logId);
    if (updated != null && mounted) {
      setState(() {
        _currentLog = updated;
      });
      context.read<DriveHoursProvider>().loadLearnerAndLogs(_currentLog.learnerId);
    }
  }

  String _getWeatherLabel(BuildContext context, String weatherId) {
    if (weatherId.isEmpty) return context.l10n.commonNotRecorded;
    return localizedWeatherLabel(context, weatherId);
  }

  IconData _getWeatherIcon(String weatherId) {
    switch (weatherId) {
      case 'clear':
        return Icons.wb_sunny;
      case 'rain_light':
      case 'rain_heavy':
        return Icons.grain;
      case 'snow_ice':
        return Icons.ac_unit;
      case 'fog':
        return Icons.cloud;
      case 'wind':
        return Icons.air;
      default:
        return Icons.wb_sunny_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeTag = context.localeTag;
    final log = _currentLog;
    final fullDateStr = DateFormat('EEEE, MMMM d, y', localeTag).format(log.startTime);
    final timeStr =
        '${DateFormat.jm(localeTag).format(log.startTime)} – ${DateFormat.jm(localeTag).format(log.endTime)}';
    final totalMinutes = log.dayMinutes + log.nightMinutes;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.detailTitle(log.driveNumber)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: l10n.manualEditLogTitle,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ManualAddLogScreen(
                    learnerId: log.learnerId,
                    existingLog: log,
                  ),
                ),
              );
              if (mounted) {
                await _refreshLog();
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Card: Date, Time & Drive Number
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                        child: Text(
                          '#${log.driveNumber}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        fullDateStr,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        timeStr,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      const Divider(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildTimeStat(
                            context,
                            label: l10n.detailTotalTime,
                            value: TimeUtils.formatDuration(totalMinutes),
                            icon: Icons.timer_outlined,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          _buildTimeStat(
                            context,
                            label: l10n.detailDayTime,
                            value: TimeUtils.formatDuration(log.dayMinutes),
                            icon: Icons.wb_sunny_outlined,
                            color: Colors.amberAccent,
                          ),
                          _buildTimeStat(
                            context,
                            label: l10n.detailNightTime,
                            value: TimeUtils.formatDuration(log.nightMinutes),
                            icon: Icons.nightlight_outlined,
                            color: Colors.lightBlueAccent,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Conditions Card
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.detailDriveConditions,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildConditionRow(
                        context,
                        icon: Icons.location_on_outlined,
                        label: l10n.summaryLocationLabel,
                        value: log.location.isNotEmpty
                            ? log.location
                            : l10n.commonNotSpecified,
                      ),
                      if (log.roadTypes.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        _buildConditionRow(
                          context,
                          icon: Icons.add_road,
                          label: l10n.detailRoadTypes,
                          value: formatLocalizedRoadTypes(context, log.roadTypes),
                        ),
                      ],
                      const SizedBox(height: 10),
                      _buildConditionRow(
                        context,
                        icon: _getWeatherIcon(log.weather),
                        label: l10n.summaryWeather,
                        value: _getWeatherLabel(context, log.weather),
                      ),
                      const SizedBox(height: 10),
                      _buildConditionRow(
                        context,
                        icon: Icons.person_outline,
                        label: l10n.summarySupervisingDriver,
                        value: log.supervisorName.isNotEmpty
                            ? log.supervisorName
                            : l10n.commonNotRecorded,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Notes Card (if present)
              if (log.notes.isNotEmpty) ...[
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.notes, size: 20, color: Colors.white70),
                            const SizedBox(width: 8),
                            Text(
                              l10n.detailNotesObservations,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          log.notes,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Skills & Tasks Evaluated Card
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.check_circle_outline, size: 20, color: Colors.greenAccent),
                          const SizedBox(width: 8),
                          Text(
                            l10n.detailSkillsScored,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      FutureBuilder<List<TaskEvaluation>>(
                        future: DatabaseHelper().getEvaluationsForDrive(log.logId),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          if (!snapshot.hasData || snapshot.data!.isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                l10n.detailNoSkillsScored,
                                style: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 13,
                                ),
                              ),
                            );
                          }

                          final evals = snapshot.data!;
                          final locale = context.activeLocale;
                          // Group evaluations by parent lesson
                          final Map<String, List<TaskEvaluation>> evalsByLesson = {};
                          for (final e in evals) {
                            final lesson = CurriculumData.getLessonForTask(
                              e.taskId,
                              locale: locale,
                            );
                            final lessonKey = lesson?.id ?? 'other';
                            evalsByLesson.putIfAbsent(lessonKey, () => []).add(e);
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: evalsByLesson.entries.map((entry) {
                              final lesson = CurriculumData.getLessonById(
                                entry.key,
                                locale: locale,
                              );
                              final lessonTitle = lesson != null
                                  ? l10n.homeLessonTitle(lesson.lessonNumber, lesson.displayShortTitle)
                                  : l10n.detailGeneralSkills;

                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).scaffoldBackgroundColor,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.white12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      lessonTitle,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.amberAccent,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...entry.value.map((e) {
                                      final task = CurriculumData.getTaskById(
                                        e.taskId,
                                        locale: locale,
                                      );
                                      final title = task?.title ?? e.taskId;
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                title,
                                                style: const TextStyle(fontSize: 13),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            _buildSkillBadge(context, e.rating),
                                          ],
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Bottom Edit Button
              ElevatedButton.icon(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ManualAddLogScreen(
                        learnerId: log.learnerId,
                        existingLog: log,
                      ),
                    ),
                  );
                  if (mounted) {
                    await _refreshLog();
                  }
                },
                icon: const Icon(Icons.edit),
                label: Text(l10n.detailEditThisLog, style: const TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeStat(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade400,
          ),
        ),
      ],
    );
  }

  Widget _buildConditionRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey.shade400),
        const SizedBox(width: 10),
        Text(
          '$label: ',
          style: TextStyle(fontSize: 13, color: Colors.grey.shade400),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillBadge(BuildContext context, int rating) {
    final l10n = context.l10n;
    final Color color;
    final String label;
    final IconData icon;
    switch (rating) {
      case 3:
        color = Colors.greenAccent;
        label = l10n.ratingIndependent;
        icon = Icons.check_circle_outline;
        break;
      case 2:
        color = Colors.lightBlueAccent;
        label = l10n.ratingProficient;
        icon = Icons.thumb_up_alt_outlined;
        break;
      case 1:
      default:
        color = Colors.orangeAccent;
        label = l10n.ratingNeedsHelp;
        icon = Icons.warning_amber_rounded;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
