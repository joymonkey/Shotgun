import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/drive_hours_provider.dart';
import '../models/drive_log.dart';
import '../models/curriculum.dart';
import '../data/database_helper.dart';
import '../data/curriculum_data.dart';
import '../services/pdf_export_service.dart';
import '../providers/settings_provider.dart';
import 'manual_add_log_screen.dart';
import 'drive_log_detail_screen.dart';
import '../services/csv_import_export_service.dart';

class DriveLogListScreen extends StatelessWidget {
  const DriveLogListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DriveHoursProvider>();
    final logs = provider.logs;
    final learner = provider.currentLearner;
    final isOfflineMode = context.watch<SettingsProvider>().isOfflineMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Drive Logs'),
        actions: [
          if (learner != null)
            PopupMenuButton<String>(
              icon: const Icon(Icons.share),
              tooltip: 'Export & Share',
              onSelected: (value) async {
                if (value == 'pdf') {
                  if (logs.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No drive logs to export.')),
                    );
                    return;
                  }
                  await PdfExportService.exportLogsToPdf(
                    learner: learner,
                    logs: logs,
                    context: context,
                    isOfflineMode: isOfflineMode,
                  );
                } else if (value == 'csv_share') {
                  if (logs.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No drive logs to share.')),
                    );
                    return;
                  }
                  final box = context.findRenderObject() as RenderBox?;
                  await CsvImportExportService.exportAndShareLogs(
                    learner: learner,
                    logs: logs,
                    sharePositionOrigin: box != null
                        ? box.localToGlobal(Offset.zero) & box.size
                        : null,
                  );
                } else if (value == 'csv_import') {
                  final result = await CsvImportExportService.importLogsFromCsv(
                    learnerId: learner.learnerId,
                  );
                  if (!context.mounted) return;
                  if (result.success) {
                    await context.read<DriveHoursProvider>().reloadCurrentLearner();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Successfully imported ${result.totalCount} drive logs from ${result.fileName}!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else if (result.errorMessage != null &&
                      result.errorMessage != 'No file selected.') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(result.errorMessage!),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'csv_share',
                  child: Row(
                    children: [
                      Icon(Icons.share, color: Colors.greenAccent),
                      SizedBox(width: 12),
                      Text('Quick Share / AirDrop (CSV)'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'pdf',
                  child: Row(
                    children: [
                      Icon(Icons.picture_as_pdf, color: Colors.blueAccent),
                      SizedBox(width: 12),
                      Text('Export RMV PDF'),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem(
                  value: 'csv_import',
                  child: Row(
                    children: [
                      Icon(Icons.file_download, color: Colors.amberAccent),
                      SizedBox(width: 12),
                      Text('Import Drives from CSV'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: logs.isEmpty
          ? const Center(child: Text('No drive logs found.'))
          : ListView.separated(
              itemCount: logs.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final log = logs[index];
                return _buildLogTile(context, log, isOfflineMode);
              },
            ),
    );
  }

  Widget _buildLogTile(BuildContext context, DriveLog log, bool isOfflineMode) {
    final dateStr = DateFormat('EEE, MMM d, y').format(log.startTime);
    final timeStr =
        '${DateFormat.jm().format(log.startTime)} - ${DateFormat.jm().format(log.endTime)}';

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Text('${log.driveNumber}'),
      ),
      title: Text('$dateStr  •  $timeStr',
          style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          if (log.dayMinutes > 0) Text('Day: ${log.dayMinutes} mins'),
          if (log.nightMinutes > 0) Text('Night: ${log.nightMinutes} mins'),
          if (log.location.isNotEmpty) Text('Location: ${log.location}'),
          if (log.weather.isNotEmpty) Text('Weather: ${log.weather}'),
          if (log.notes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text('Notes: ${log.notes}',
                  style: const TextStyle(fontStyle: FontStyle.italic)),
            ),
          // Evaluated skills for this drive
          FutureBuilder<List<TaskEvaluation>>(
            future: DatabaseHelper().getEvaluationsForDrive(log.logId),
            builder: (context, snapshot) {
              if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                final evals = snapshot.data!;
                final Map<String, List<TaskEvaluation>> evalsByLesson = {};
                for (final e in evals) {
                  final lesson = CurriculumData.getLessonForTask(e.taskId);
                  final lessonKey = lesson?.id ?? 'other';
                  evalsByLesson.putIfAbsent(lessonKey, () => []).add(e);
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Skills Scored:',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      ...evalsByLesson.entries.map((entry) {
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
                      }),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 4),
          if (!isOfflineMode)
            Text('Supervisor: ${log.supervisorName}',
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
        ],
      ),
      isThreeLine: true,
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
      trailing: IconButton(
        icon: const Icon(Icons.edit, size: 20),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ManualAddLogScreen(
                learnerId: log.learnerId,
                existingLog: log,
              ),
            ),
          );
          if (context.mounted) {
            final learner = context.read<DriveHoursProvider>().currentLearner;
            if (learner != null) {
              context.read<DriveHoursProvider>().loadLearnerAndLogs(learner.learnerId);
            }
          }
        },
      ),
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
