import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../providers/curriculum_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../config/state_rules.dart';
import '../data/curriculum_data.dart';
import '../services/csv_import_export_service.dart';
import '../services/pdf_export_service.dart';
import '../services/shotgun_backup_service.dart';

class SettingsScreen extends StatefulWidget {
  final bool embeddedInTab;

  const SettingsScreen({super.key, this.embeddedInTab = false});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> _editTargetHours(SettingsProvider settingsProvider) async {
    final rules = settingsProvider.activeStateRules;
    final totalController = TextEditingController(
      text: rules.totalHoursRequired.toString(),
    );
    final nightController = TextEditingController(
      text: rules.nightHoursRequired.toString(),
    );

    final result = await showDialog<Map<String, int>>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Target Hours'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: totalController,
                decoration: const InputDecoration(
                  labelText: 'Total Supervised Hours',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nightController,
                decoration: const InputDecoration(
                  labelText: 'Night Driving Hours',
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final total = int.tryParse(totalController.text.trim());
                final night = int.tryParse(nightController.text.trim());
                if (total != null && night != null) {
                  Navigator.pop(context, {'total': total, 'night': night});
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (result != null && mounted) {
      await settingsProvider.updateTargetHours(
        result['total']!,
        result['night']!,
      );
    }
  }

  Future<void> _editLearnerName() async {
    final provider = context.read<DriveHoursProvider>();
    final currentName = provider.currentLearner?.name ?? '';
    final controller = TextEditingController(text: currentName);

    final newName = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Learner Name'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "e.g., Alex"),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (newName != null &&
        newName.isNotEmpty &&
        newName != currentName &&
        mounted) {
      provider.updateLearnerName(newName);
    }
  }

  Future<void> _addNewLearner() async {
    final provider = context.read<DriveHoursProvider>();
    final controller = TextEditingController();

    final newName = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Learner'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "e.g., Sarah"),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (newName != null && newName.isNotEmpty && mounted) {
      await provider.addNewLearner(newName);
    }
  }

  Future<void> _deleteLearner() async {
    final provider = context.read<DriveHoursProvider>();
    final currentName = provider.currentLearner?.name ?? 'this learner';

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Learner?'),
          content: Text(
            'Are you sure you want to delete "$currentName" and all their associated driving logs?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      await provider.deleteCurrentLearner();
      if (mounted &&
          context.read<DriveHoursProvider>().currentLearner == null) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    }
  }

  Future<void> _selectTime(BuildContext context, bool isStart) async {
    final settings = context.read<SettingsProvider>();
    final initialTime = isStart
        ? settings.nightTimeStart
        : settings.nightTimeEnd;

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (picked != null && picked != initialTime && context.mounted) {
      if (isStart) {
        settings.updateNightTimeStart(picked);
      } else {
        settings.updateNightTimeEnd(picked);
      }
    }
  }

  Future<void> _wipeData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Wipe All Data?'),
          content: const Text(
            'Are you absolutely sure you want to delete all driving logs and start over? '
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('WIPE DATA'),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      await context.read<DriveHoursProvider>().wipeData();
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    }
  }

  Future<void> _exportShotgunBackup() async {
    final driveProvider = context.read<DriveHoursProvider>();
    final learner = driveProvider.currentLearner;

    if (learner == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No learner profile available to back up.'),
        ),
      );
      return;
    }

    final box = context.findRenderObject() as RenderBox?;
    await ShotgunBackupService.exportAndShareBackup(
      learner: learner,
      sharePositionOrigin: box != null
          ? box.localToGlobal(Offset.zero) & box.size
          : null,
    );
  }

  Future<void> _importShotgunBackup() async {
    final driveProvider = context.read<DriveHoursProvider>();
    final curriculumProvider = context.read<CurriculumProvider>();
    final learner = driveProvider.currentLearner;

    if (learner == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select or create a learner profile first.'),
        ),
      );
      return;
    }

    final result = await ShotgunBackupService.importAndMergeBackup(
      targetLearnerId: learner.learnerId,
    );

    if (!mounted) return;

    if (result.success) {
      await driveProvider.reloadCurrentLearner();
      await curriculumProvider.loadCurriculumForLearner(learner.learnerId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Merged backup: ${result.drivesAdded} new drives, '
            '${result.drivesUpdated} updated, '
            '${result.evaluationsMerged} skill ratings!',
          ),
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

  Future<void> _addSupervisorDialog() async {
    final provider = context.read<DriveHoursProvider>();
    final nameController = TextEditingController();
    final initialsController = TextEditingController();

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Supervising Driver'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'e.g., Mom, Dad, or Full Name',
              ),
              textCapitalization: TextCapitalization.words,
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: initialsController,
              decoration: const InputDecoration(
                labelText: 'Initials (Optional, for PDF Log)',
                hintText: 'e.g., JS',
              ),
              textCapitalization: TextCapitalization.characters,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (saved == true && nameController.text.trim().isNotEmpty && mounted) {
      await provider.addSupervisor(
        name: nameController.text.trim(),
        initials: initialsController.text.trim(),
      );
    }
  }

  Future<void> _selectPermitIssueDate() async {
    final provider = context.read<DriveHoursProvider>();
    final learner = provider.currentLearner;
    if (learner == null) return;

    final picked = await showDatePicker(
      context: context,
      initialDate: learner.permitIssueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null && mounted) {
      await provider.updateLearnerDetails(permitIssueDate: picked);
    }
  }

  Future<void> _shareLogsCsv() async {
    final driveProvider = context.read<DriveHoursProvider>();
    final learner = driveProvider.currentLearner;
    final logs = driveProvider.logs;

    if (learner == null || logs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No drive logs available to share.')),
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
  }

  Future<void> _importLogsCsv() async {
    final driveProvider = context.read<DriveHoursProvider>();
    final learner = driveProvider.currentLearner;

    if (learner == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select or create a learner profile first.'),
        ),
      );
      return;
    }

    final result = await CsvImportExportService.importLogsFromCsv(
      learnerId: learner.learnerId,
    );

    if (!mounted) return;

    if (result.success) {
      await driveProvider.reloadCurrentLearner();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Successfully imported ${result.totalCount} drive logs from ${result.fileName}!',
          ),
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

  Future<void> _exportPdf() async {
    final driveProvider = context.read<DriveHoursProvider>();
    final settings = context.read<SettingsProvider>();
    final learner = driveProvider.currentLearner;
    final logs = driveProvider.logs;

    if (learner == null || logs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No drive logs available to export.')),
      );
      return;
    }

    await PdfExportService.exportLogsToPdf(
      learner: learner,
      logs: logs,
      context: context,
      stateRules: settings.activeStateRules,
      supervisors: driveProvider.supervisors,
      isOfflineMode: settings.isOfflineMode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !widget.embeddedInTab,
        title: const Text('Settings'),
      ),
      body: Consumer2<DriveHoursProvider, SettingsProvider>(
        builder: (context, driveProvider, settingsProvider, _) {
          final rules = settingsProvider.activeStateRules;
          final hoursSummary = rules.totalHoursRequired > 0
              ? '${rules.totalHoursRequired} hrs total'
                    '${rules.nightHoursRequired > 0 ? ' Â· ${rules.nightHoursRequired} night' : ''}'
              : 'No required hours';

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              _section('Learner', [
                ListTile(
                  leading: const Icon(Icons.school_outlined),
                  title: const Text('Active learner'),
                  trailing: driveProvider.allLearners.length <= 1
                      ? Text(
                          driveProvider.currentLearner?.name ?? 'Not set',
                          style: const TextStyle(fontSize: 15),
                        )
                      : DropdownButton<String>(
                          value: driveProvider.currentLearner?.learnerId,
                          underline: const SizedBox(),
                          onChanged: (String? newId) {
                            if (newId != null) {
                              driveProvider.switchLearner(newId);
                            }
                          },
                          items: driveProvider.allLearners.map((learner) {
                            return DropdownMenuItem<String>(
                              value: learner.learnerId,
                              child: Text(learner.name),
                            );
                          }).toList(),
                        ),
                ),
                ListTile(
                  leading: const Icon(Icons.person_add_alt_1_outlined),
                  title: const Text('Add learner'),
                  onTap: _addNewLearner,
                ),
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: const Text('Rename learner'),
                  onTap: _editLearnerName,
                ),
                if (driveProvider.allLearners.length > 1)
                  ListTile(
                    leading: const Icon(
                      Icons.person_remove_outlined,
                      color: AppTheme.plateRed,
                    ),
                    title: const Text(
                      'Delete learner',
                      style: TextStyle(color: AppTheme.plateRed),
                    ),
                    onTap: _deleteLearner,
                  ),
                ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: const Text('Permit issue date'),
                  subtitle: Text(
                    driveProvider.currentLearner?.permitIssueDate != null
                        ? DateFormat.yMMMd().format(
                            driveProvider.currentLearner!.permitIssueDate!,
                          )
                        : 'Not set',
                  ),
                  trailing: const Icon(Icons.calendar_today_outlined, size: 18),
                  onTap: _selectPermitIssueDate,
                ),
              ]),
              _section('State & goals', [
                ListTile(
                  leading: const Icon(Icons.map_outlined),
                  title: Text(rules.stateName),
                  subtitle: Text(hoursSummary),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _pickState(settingsProvider),
                ),
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: const Text('Edit target hours'),
                  onTap: () => _editTargetHours(settingsProvider),
                ),
                ListTile(
                  leading: const Icon(Icons.nights_stay_outlined),
                  title: const Text('Night driving starts'),
                  trailing: Text(
                    settingsProvider.nightTimeStart.format(context),
                  ),
                  onTap: () => _selectTime(context, true),
                ),
                ListTile(
                  leading: const Icon(Icons.wb_sunny_outlined),
                  title: const Text('Night driving ends'),
                  trailing: Text(settingsProvider.nightTimeEnd.format(context)),
                  onTap: () => _selectTime(context, false),
                ),
              ]),
              _section('Supervising drivers', [
                ...driveProvider.supervisors.map((sup) {
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 16,
                      child: Text(
                        sup.displayInitials.isNotEmpty
                            ? sup.displayInitials
                            : 'S',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(sup.name),
                    subtitle: Text(
                      sup.isDefault ? 'Default' : sup.relationship,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!sup.isDefault)
                          TextButton(
                            onPressed: () => driveProvider.setDefaultSupervisor(
                              sup.supervisorId,
                            ),
                            child: const Text('Set default'),
                          ),
                        if (driveProvider.supervisors.length > 1)
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: AppTheme.plateRed,
                              size: 20,
                            ),
                            tooltip: 'Remove',
                            onPressed: () => driveProvider.deleteSupervisor(
                              sup.supervisorId,
                            ),
                          ),
                      ],
                    ),
                  );
                }),
                ListTile(
                  leading: const Icon(Icons.person_add_alt_1_outlined),
                  title: const Text('Add supervising driver'),
                  onTap: _addSupervisorDialog,
                ),
              ]),
              _section('Backup & export', [
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined),
                  title: const Text('Printable driving log (PDF)'),
                  onTap: _exportPdf,
                ),
                ListTile(
                  leading: const Icon(Icons.backup_outlined),
                  title: const Text('Back up (.shotgun)'),
                  subtitle: const Text('Drives, skills and badges'),
                  onTap: _exportShotgunBackup,
                ),
                ListTile(
                  leading: const Icon(Icons.merge_type),
                  title: const Text('Restore or merge backup'),
                  onTap: _importShotgunBackup,
                ),
                ListTile(
                  leading: const Icon(Icons.table_chart_outlined),
                  title: const Text('Export drives (CSV)'),
                  onTap: _shareLogsCsv,
                ),
                ListTile(
                  leading: const Icon(Icons.file_download_outlined),
                  title: const Text('Import drives (CSV)'),
                  onTap: _importLogsCsv,
                ),
              ]),
              _section('About', [
                ListTile(
                  leading: const Icon(Icons.account_balance_outlined),
                  title: Text('${rules.stateName} DMV/RMV'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => launchUrl(
                    Uri.parse(rules.officialAgencyUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.language_outlined),
                  title: const Text('Website & user guide'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => launchUrl(
                    Uri.parse(AppConfig.websiteUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: const Text('Privacy policy'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => launchUrl(
                    Uri.parse(AppConfig.privacyPolicyUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
                Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    leading: const Icon(Icons.menu_book_outlined),
                    title: const Text('Curriculum sources'),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    children: CurriculumData.attributions.map((attr) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              attr.title,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${attr.developer}\n${attr.focus}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.textSecondary,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                  child: Text(
                    'Independent app by ${AppConfig.publisherName}. Not affiliated with any state RMV or DMV.',
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ),
              ]),
              _section('Danger zone', [
                ListTile(
                  leading: const Icon(
                    Icons.delete_forever_outlined,
                    color: AppTheme.plateRed,
                  ),
                  title: const Text(
                    'Wipe all app data',
                    style: TextStyle(color: AppTheme.plateRed),
                  ),
                  onTap: _wipeData,
                ),
              ]),
            ],
          );
        },
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    final spaced = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      spaced.add(children[i]);
      if (i < children.length - 1) {
        spaced.add(const Divider(height: 1, indent: 56));
      }
    }
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(title.toUpperCase(), style: AppTheme.sectionLabelStyle),
          ),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(children: spaced),
          ),
        ],
      ),
    );
  }

  Future<void> _pickState(SettingsProvider settingsProvider) async {
    final entries = supportedStates.entries.toList()
      ..sort((a, b) => a.value.stateName.compareTo(b.value.stateName));
    final code = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SizedBox(
        height: MediaQuery.of(ctx).size.height * 0.7,
        child: ListView(
          children: [
            for (final e in entries)
              ListTile(
                title: Text(e.value.stateName),
                trailing: e.key == settingsProvider.activeStateCode
                    ? const Icon(
                        Icons.check,
                        color: AppTheme.interstateGreenBright,
                      )
                    : null,
                onTap: () => Navigator.pop(ctx, e.key),
              ),
          ],
        ),
      ),
    );
    if (code != null) settingsProvider.updateStateCode(code);
  }
}
