import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../config/road_type_options.dart';
import '../config/weather_options.dart';
import '../data/curriculum_data.dart';
import '../data/database_helper.dart';
import '../models/curriculum.dart';
import '../models/drive_log.dart';
import '../providers/curriculum_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../services/csv_import_export_service.dart';
import '../services/pdf_export_service.dart';
import '../services/shotgun_backup_service.dart';
import '../theme/app_theme.dart';
import '../utils/time_utils.dart';
import 'drive_log_detail_screen.dart';
import 'manual_add_log_screen.dart';

class DriveLogListScreen extends StatelessWidget {
  final bool embeddedInTab;

  const DriveLogListScreen({super.key, this.embeddedInTab = false});

  String _weatherLabel(String weatherId) {
    if (weatherId.isEmpty) return '';
    final match = weatherOptions.where((w) => w.id == weatherId);
    return match.isNotEmpty ? match.first.label : weatherId;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DriveHoursProvider>();
    final logs = provider.logs;
    final learner = provider.currentLearner;
    final isOfflineMode = context.watch<SettingsProvider>().isOfflineMode;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !embeddedInTab,
        title: const Text('Logbook'),
        actions: [
          if (learner != null)
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              tooltip: 'Log Past Drive',
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ManualAddLogScreen(learnerId: learner.learnerId),
                  ),
                );
                if (context.mounted) {
                  provider.loadLearnerAndLogs(learner.learnerId);
                }
              },
            ),
          if (learner != null)
            PopupMenuButton<String>(
              icon: const Icon(Icons.ios_share),
              tooltip: 'Export, Backup & Merge',
              onSelected: (value) async {
                final box = context.findRenderObject() as RenderBox?;
                final origin = box != null
                    ? box.localToGlobal(Offset.zero) & box.size
                    : null;

                if (value == 'shotgun_export') {
                  await ShotgunBackupService.exportAndShareBackup(
                    learner: learner,
                    sharePositionOrigin: origin,
                  );
                } else if (value == 'shotgun_import') {
                  final result =
                      await ShotgunBackupService.importAndMergeBackup(
                    targetLearnerId: learner.learnerId,
                  );
                  if (!context.mounted) return;
                  if (result.success) {
                    await context
                        .read<DriveHoursProvider>()
                        .reloadCurrentLearner();
                    if (!context.mounted) return;
                    await context
                        .read<CurriculumProvider>()
                        .loadCurriculumForLearner(learner.learnerId);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Merged ${result.drivesAdded} new drives, '
                          '${result.drivesUpdated} updated, '
                          '${result.evaluationsMerged} skill ratings!',
                        ),
                      ),
                    );
                  } else if (result.errorMessage != null &&
                      result.errorMessage != 'No file selected.') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(result.errorMessage!)),
                    );
                  }
                } else if (value == 'pdf') {
                  if (logs.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No drive logs to export.')),
                    );
                    return;
                  }
                  final rules =
                      context.read<SettingsProvider>().activeStateRules;
                  await PdfExportService.exportLogsToPdf(
                    learner: learner,
                    logs: logs,
                    context: context,
                    stateRules: rules,
                    supervisors: provider.supervisors,
                    isOfflineMode: isOfflineMode,
                  );
                } else if (value == 'csv_share') {
                  if (logs.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No drive logs to share.')),
                    );
                    return;
                  }
                  await CsvImportExportService.exportAndShareLogs(
                    learner: learner,
                    logs: logs,
                    sharePositionOrigin: origin,
                  );
                } else if (value == 'csv_import') {
                  final result = await CsvImportExportService.importLogsFromCsv(
                    learnerId: learner.learnerId,
                  );
                  if (!context.mounted) return;
                  if (result.success) {
                    await context
                        .read<DriveHoursProvider>()
                        .reloadCurrentLearner();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Imported ${result.totalCount} drive logs from ${result.fileName}.',
                        ),
                      ),
                    );
                  } else if (result.errorMessage != null &&
                      result.errorMessage != 'No file selected.') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(result.errorMessage!)),
                    );
                  }
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'shotgun_export',
                  child: Row(
                    children: [
                      Icon(Icons.backup_outlined,
                          color: AppTheme.interstateGreenBright),
                      SizedBox(width: 12),
                      Text('Export / Email Backup (.shotgun)'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'shotgun_import',
                  child: Row(
                    children: [
                      Icon(Icons.merge_type, color: AppTheme.halogenAmber),
                      SizedBox(width: 12),
                      Text('Import & Merge (.shotgun)'),
                    ],
                  ),
                ),
                PopupMenuDivider(),
                PopupMenuItem(
                  value: 'pdf',
                  child: Row(
                    children: [
                      Icon(Icons.picture_as_pdf, color: AppTheme.plateBlue),
                      SizedBox(width: 12),
                      Text('Printable Driving Log (PDF)'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'csv_share',
                  child: Row(
                    children: [
                      Icon(Icons.table_chart_outlined,
                          color: AppTheme.textSecondary),
                      SizedBox(width: 12),
                      Text('Export CSV Spreadsheet'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'csv_import',
                  child: Row(
                    children: [
                      Icon(Icons.file_download_outlined,
                          color: AppTheme.textSecondary),
                      SizedBox(width: 12),
                      Text('Import CSV'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          if (logs.isNotEmpty) _buildSummaryStrip(provider, logs.length),
          Expanded(
            child: logs.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.receipt_long_outlined,
                              size: 44, color: AppTheme.textMuted),
                          SizedBox(height: 12),
                          Text(
                            'Your logbook is empty',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Completed drives and manual entries will appear here, ready to merge or print for the DMV.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 13, color: AppTheme.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                    itemCount: logs.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        _buildLogCard(context, logs[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryStrip(DriveHoursProvider provider, int count) {
    final dayHrs = (provider.totalDayMinutes / 60).toStringAsFixed(1);
    final nightHrs = (provider.totalNightMinutes / 60).toStringAsFixed(1);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.cockpitSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _summaryMetric('DRIVES', '$count', AppTheme.textPrimary),
          _verticalDivider(),
          _summaryMetric('DAY', '${dayHrs}h', AppTheme.interstateGreenBright),
          _verticalDivider(),
          _summaryMetric('NIGHT', '${nightHrs}h', AppTheme.halogenAmber),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(width: 1, height: 24, color: AppTheme.hairlineBorder);
  }

  Widget _summaryMetric(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.tabularStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: valueColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(label,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
              color: AppTheme.textMuted,
            )),
      ],
    );
  }

  Widget _buildLogCard(BuildContext context, DriveLog log) {
    final dateStr = DateFormat('EEE, MMM d, y').format(log.startTime);
    final timeStr =
        '${DateFormat.jm().format(log.startTime)} – ${DateFormat.jm().format(log.endTime)}';
    final totalMins = log.dayMinutes + log.nightMinutes;
    final roadStr = formatRoadTypes(log.roadTypes);
    final weatherStr = _weatherLabel(log.weather);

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppTheme.cockpitElevated,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.hairlineBorder),
                    ),
                    child: Text(
                      '#${log.driveNumber}',
                      style: AppTheme.tabularStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.interstateGreenBright,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dateStr,
                          style: const TextStyle(
                              fontSize: 14.5, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          timeStr,
                          style: const TextStyle(
                              fontSize: 12, color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    TimeUtils.formatDuration(totalMins),
                    style: AppTheme.tabularStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 19),
                    color: AppTheme.textSecondary,
                    tooltip: 'Edit Log',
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
                      if (context.mounted) {
                        final learner =
                            context.read<DriveHoursProvider>().currentLearner;
                        if (learner != null) {
                          context
                              .read<DriveHoursProvider>()
                              .loadLearnerAndLogs(learner.learnerId);
                        }
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (log.dayMinutes > 0)
                    _pill('Day ${log.dayMinutes}m', AppTheme.interstateGreenBright),
                  if (log.nightMinutes > 0)
                    _pill('Night ${log.nightMinutes}m', AppTheme.halogenAmber),
                  if (roadStr.isNotEmpty) _pill(roadStr, AppTheme.textSecondary),
                  if (weatherStr.isNotEmpty)
                    _pill(weatherStr, AppTheme.plateBlue),
                  if (log.supervisorName.isNotEmpty)
                    _pill('Sup: ${log.supervisorName}', AppTheme.textMuted),
                ],
              ),
              if (log.location.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  log.location,
                  style: const TextStyle(
                      fontSize: 12.5, color: AppTheme.textSecondary),
                ),
              ],
              if (log.notes.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  log.notes,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontStyle: FontStyle.italic,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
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
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Wrap(
                      spacing: 8,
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
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            ...entry.value.map((e) {
                              final Color c = switch (e.rating) {
                                3 => AppTheme.interstateGreenBright,
                                2 => AppTheme.plateBlue,
                                _ => AppTheme.halogenAmber,
                              };
                              return Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.only(right: 3),
                                decoration: BoxDecoration(
                                  color: c,
                                  shape: BoxShape.circle,
                                ),
                              );
                            }),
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
      ),
    );
  }

  Widget _pill(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
