import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../config/state_rules.dart';
import '../data/curriculum_data.dart';
import '../services/csv_import_export_service.dart';
import '../services/pdf_export_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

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
      isOfflineMode: settings.isOfflineMode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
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
                leading: const Icon(Icons.share, color: Colors.greenAccent),
                title: const Text('Share Drives (Quick Share & AirDrop)'),
                subtitle: const Text(
                  'Export CSV and share via Quick Share, AirDrop, or Email',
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
                  'Load driving records from an exported CSV file',
                ),
                onTap: _importLogsCsv,
              ),
              ListTile(
                leading: const Icon(
                  Icons.picture_as_pdf,
                  color: Colors.blueAccent,
                ),
                title: const Text('Export Official RMV PDF'),
                subtitle: const Text(
                  'Generate printable Massachusetts driving log',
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
