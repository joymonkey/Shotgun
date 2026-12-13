import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';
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
        const SnackBar(content: Text('No learner profile available to back up.')),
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
          return ListView(
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Learner Profiles',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.school),
                title: const Text('Active Learner'),
                trailing: driveProvider.allLearners.length <= 1
                    ? Text(
                        driveProvider.currentLearner?.name ?? 'Not Set',
                        style: const TextStyle(fontSize: 16),
                      )
                    : DropdownButton<String>(
                        value: driveProvider.currentLearner?.learnerId,
                        underline: const SizedBox(),
                        onChanged: (String? newId) {
                          if (newId != null) driveProvider.switchLearner(newId);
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
                leading: const Icon(Icons.map),
                title: Row(
                  children: [
                    const Text('State: '),
                    const SizedBox(width: 8),
                    DropdownButton<String>(
                      value: settingsProvider.activeStateCode,
                      underline: const SizedBox(),
                      onChanged: (String? newCode) {
                        if (newCode != null) {
                          settingsProvider.updateStateCode(newCode);
                        }
                      },
                      items: supportedStates.keys.map((code) {
                        return DropdownMenuItem<String>(
                          value: code,
                          child: Text(
                            code,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      '${settingsProvider.activeStateRules.totalHoursRequired} Total hrs / ${settingsProvider.activeStateRules.nightHoursRequired} Night hrs',
                    ),
                    if (settingsProvider.activeStateRules.hasWeatherRequirement)
                      const Text(
                        '• Inclement weather driving required',
                        style: TextStyle(color: Colors.orange, fontSize: 13),
                      ),
                    if (settingsProvider.activeStateRules.requiresParentCourse)
                      const Text(
                        '• Parent class required',
                        style: TextStyle(color: Colors.orange, fontSize: 13),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      'Notes: ${settingsProvider.activeStateRules.notes}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  tooltip: 'Edit target hours',
                  onPressed: () => _editTargetHours(settingsProvider),
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.person_add),
                title: const Text('Add New Learner'),
                onTap: _addNewLearner,
              ),
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Rename Current Learner'),
                onTap: _editLearnerName,
              ),
              if (driveProvider.allLearners.length > 1)
                ListTile(
                  leading: const Icon(
                    Icons.person_remove,
                    color: Colors.redAccent,
                  ),
                  title: const Text(
                    'Delete Current Learner',
                    style: TextStyle(color: Colors.redAccent),
                  ),
                  onTap: _deleteLearner,
                ),
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: const Text('Permit Issue Date'),
                subtitle: Text(
                  driveProvider.currentLearner?.permitIssueDate != null
                      ? DateFormat.yMMMd()
                          .format(driveProvider.currentLearner!.permitIssueDate!)
                      : 'Not set (optional — tracks 6-month holding period)',
                ),
                trailing: const Icon(Icons.calendar_today, size: 20),
                onTap: _selectPermitIssueDate,
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Supervising Drivers',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...driveProvider.supervisors.map((sup) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 16,
                    child: Text(
                      sup.displayInitials.isNotEmpty ? sup.displayInitials : 'S',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(sup.name),
                  subtitle: Text(
                    sup.isDefault ? 'Default Supervisor' : sup.relationship,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!sup.isDefault)
                        TextButton(
                          onPressed: () =>
                              driveProvider.setDefaultSupervisor(sup.supervisorId),
                          child: const Text('Set Default'),
                        ),
                      if (driveProvider.supervisors.length > 1)
                        IconButton(
                          icon: const Icon(Icons.delete_outline,
                              color: Colors.redAccent, size: 20),
                          onPressed: () =>
                              driveProvider.deleteSupervisor(sup.supervisorId),
                        ),
                    ],
                  ),
                );
              }),
              ListTile(
                leading: const Icon(Icons.person_add_alt_1),
                title: const Text('Add Supervising Driver'),
                subtitle: const Text('e.g., Mom, Dad, or other licensed adult'),
                onTap: _addSupervisorDialog,
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Night Driving Hours',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.nights_stay),
                title: const Text('Night Driving Starts At'),
                subtitle: Text(settingsProvider.nightTimeStart.format(context)),
                trailing: const Icon(Icons.access_time, size: 20),
                onTap: () => _selectTime(context, true),
              ),
              ListTile(
                leading: const Icon(Icons.wb_sunny),
                title: const Text('Night Driving Ends At'),
                subtitle: Text(settingsProvider.nightTimeEnd.format(context)),
                trailing: const Icon(Icons.access_time, size: 20),
                onTap: () => _selectTime(context, false),
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Data Transfer & Sharing',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.backup_outlined, color: Colors.tealAccent),
                title: const Text('Export / Email Full Backup (.shotgun)'),
                subtitle: const Text(
                  'Email, Save to Files, Quick Share, or AirDrop drives, skills & badges',
                ),
                onTap: _exportShotgunBackup,
              ),
              ListTile(
                leading: const Icon(Icons.merge_type, color: Colors.tealAccent),
                title: const Text('Import & Merge Backup (.shotgun)'),
                subtitle: const Text(
                  'Safely merge another supervisor\'s drives & skill progress without duplicates',
                ),
                onTap: _importShotgunBackup,
              ),
              ListTile(
                leading: const Icon(Icons.share, color: Colors.greenAccent),
                title: const Text('Export Drives as CSV (Spreadsheet)'),
                subtitle: const Text(
                  'Share raw drive rows as a CSV file',
                ),
                onTap: _shareLogsCsv,
              ),
              ListTile(
                leading: const Icon(
                  Icons.file_download,
                  color: Colors.amberAccent,
                ),
                title: const Text('Import Drives from CSV'),
                subtitle: const Text(
                  'Load driving records from a CSV file',
                ),
                onTap: _importLogsCsv,
              ),
              ListTile(
                leading: const Icon(
                  Icons.picture_as_pdf,
                  color: Colors.blueAccent,
                ),
                title: const Text('Export Printable Driving Log (PDF)'),
                subtitle: const Text(
                  'Generate printable driving log for parent certification',
                ),
                onTap: _exportPdf,
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Danger Zone',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.delete_forever,
                  color: Colors.redAccent,
                ),
                title: const Text(
                  'Wipe All App Data',
                  style: TextStyle(color: Colors.redAccent),
                ),
                subtitle: const Text('Delete all logs and start fresh'),
                onTap: _wipeData,
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Official Resources & About',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.account_balance_outlined),
                title: Text(
                  'Official ${settingsProvider.activeStateRules.stateName} DMV/RMV (.gov)',
                ),
                subtitle: Text(
                  settingsProvider.activeStateRules.officialAgencyUrl,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.open_in_new, size: 18),
                onTap: () async {
                  final uri = Uri.parse(
                    settingsProvider.activeStateRules.officialAgencyUrl,
                  );
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                },
              ),
              ListTile(
                leading: const Icon(Icons.language_outlined),
                title: const Text(
                  '${AppConfig.defaultFullName} Website & User Guide',
                ),
                subtitle: const Text(
                  '${AppConfig.websiteUrl} • Published by ${AppConfig.publisherName}',
                ),
                trailing: const Icon(Icons.open_in_new, size: 18),
                onTap: () async {
                  final uri = Uri.parse(AppConfig.websiteUrl);
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                },
              ),
              ListTile(
                leading: const Icon(Icons.shield_outlined),
                title: const Text('Privacy Policy (100% Offline / Zero Data)'),
                subtitle: const Text(AppConfig.privacyPolicyUrl),
                trailing: const Icon(Icons.open_in_new, size: 18),
                onTap: () async {
                  final uri = Uri.parse(AppConfig.privacyPolicyUrl);
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                },
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Text(
                  'Government Non-Affiliation Disclaimer: ${AppConfig.defaultFullName} is an independent practice logging and coaching application published by ${AppConfig.publisherName}. It is not affiliated with, endorsed by, or connected to the Massachusetts RMV or any state Department of Motor Vehicles.',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: Colors.white60,
                    height: 1.35,
                  ),
                ),
              ),
              const Divider(),

              // Educational Framework Attributions
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.verified_outlined,
                          size: 18,
                          color: Colors.blueAccent,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Curriculum Framework Attributions',
                          style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This app\'s 6-phase curriculum and coaching rubrics are adapted from public domain teen driver education frameworks:',
                      style: TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    ...CurriculumData.attributions.map((attr) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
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
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade400,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
