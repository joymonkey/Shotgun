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
import '../services/pdf_export_service.dart';
import '../services/shotgun_backup_service.dart';
import '../widgets/pre_drive_checklist_sheet.dart';

class SettingsScreen extends StatefulWidget {
  final bool embeddedInTab;

  const SettingsScreen({super.key, this.embeddedInTab = false});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _showPreDriveChecklist = true;

  @override
  void initState() {
    super.initState();
    getShowPreDriveChecklist().then((val) {
      if (mounted) setState(() => _showPreDriveChecklist = val);
    });
  }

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
    String typed = '';
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final canWipe = typed.trim().toUpperCase() == 'DELETE';
            return AlertDialog(
              title: const Text('Wipe all app data?'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'This permanently deletes all learners, driving logs, and '
                    'skill progress on this device. This cannot be undone.',
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    autofocus: true,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'Type DELETE to confirm',
                      hintText: 'DELETE',
                    ),
                    onChanged: (value) =>
                        setDialogState(() => typed = value),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.plateRed,
                    foregroundColor: Colors.white,
                  ),
                  onPressed:
                      canWipe ? () => Navigator.pop(context, true) : null,
                  child: const Text('Wipe data'),
                ),
              ],
            );
          },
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

  Future<void> _editSupervisorDialog() async {
    final provider = context.read<DriveHoursProvider>();
    final current = provider.defaultSupervisor;
    final nameController = TextEditingController(text: current?.name ?? '');
    final initialsController =
        TextEditingController(text: current?.initials ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Your name'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'e.g., Mom, Dad, or full name',
              ),
              textCapitalization: TextCapitalization.words,
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: initialsController,
              decoration: const InputDecoration(
                labelText: 'Initials (for the PDF log)',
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
            child: const Text('Save'),
          ),
        ],
      ),
    );

    // Controllers are intentionally not disposed here: the dialog's exit
    // animation is still running and disposing them now triggers a
    // '_dependents.isEmpty' framework assertion.
    final name = nameController.text.trim();
    final initials = initialsController.text.trim();
    if (saved != true || name.isEmpty) return;

    if (current != null) {
      await provider.updateSupervisor(
        current.copyWith(name: name, initials: initials),
      );
    } else {
      await provider.addSupervisor(
        name: name,
        initials: initials,
        makeDefault: true,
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
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icon/plate_badge.png',
              height: 24,
              filterQuality: FilterQuality.medium,
            ),
            const SizedBox(width: 10),
            const Text('Settings'),
          ],
        ),
      ),
      body: Consumer2<DriveHoursProvider, SettingsProvider>(
        builder: (context, driveProvider, settingsProvider, _) {
          final rules = settingsProvider.activeStateRules;
          final hoursSummary = rules.totalHoursRequired > 0
              ? '${rules.totalHoursRequired} hrs total'
                    '${rules.nightHoursRequired > 0 ? ' · ${rules.nightHoursRequired} night' : ''}'
              : 'No required hours';

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              _section('Profile', [
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: const Text('You (supervisor)'),
                  subtitle: Text(
                    driveProvider.defaultSupervisor?.name ?? 'Not set',
                  ),
                  trailing: const Icon(Icons.edit_outlined, size: 18),
                  onTap: _editSupervisorDialog,
                ),
                ListTile(
                  leading: const Icon(Icons.school_outlined),
                  title: const Text('Learner'),
                  subtitle: Text(
                    driveProvider.currentLearner?.name ?? 'Not set',
                  ),
                  trailing: PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert),
                    onSelected: (value) {
                      switch (value) {
                        case 'rename':
                          _editLearnerName();
                        case 'add':
                          _addNewLearner();
                        case 'delete':
                          _deleteLearner();
                      }
                    },
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                          value: 'rename', child: Text('Rename learner')),
                      const PopupMenuItem(
                          value: 'add', child: Text('Add another learner')),
                      if (driveProvider.allLearners.length > 1)
                        const PopupMenuItem(
                            value: 'delete', child: Text('Delete learner')),
                    ],
                  ),
                ),
                if (driveProvider.allLearners.length > 1)
                  ListTile(
                    leading: const Icon(Icons.swap_horiz),
                    title: const Text('Switch learner'),
                    trailing: DropdownButton<String>(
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
                  leading: const Icon(Icons.map_outlined),
                  title: const Text('State'),
                  subtitle: Text(rules.stateName),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _pickState(settingsProvider),
                ),
                ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: const Text('Permit issue date'),
                  subtitle: Text(
                    driveProvider.currentLearner?.permitIssueDate != null
                        ? DateFormat.yMMMd().format(
                            driveProvider.currentLearner!.permitIssueDate!)
                        : 'Not set',
                  ),
                  trailing: const Icon(Icons.calendar_today_outlined, size: 18),
                  onTap: _selectPermitIssueDate,
                ),
              ]),
              _section('Driving & goals', [
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: const Text('Target hours'),
                  subtitle: Text(hoursSummary),
                  trailing: const Icon(Icons.edit_outlined, size: 18),
                  onTap: () => _editTargetHours(settingsProvider),
                ),
                ListTile(
                  leading: const Icon(Icons.nights_stay_outlined),
                  title: const Text('Night driving starts'),
                  trailing:
                      Text(settingsProvider.nightTimeStart.format(context)),
                  onTap: () => _selectTime(context, true),
                ),
                ListTile(
                  leading: const Icon(Icons.wb_sunny_outlined),
                  title: const Text('Night driving ends'),
                  trailing: Text(settingsProvider.nightTimeEnd.format(context)),
                  onTap: () => _selectTime(context, false),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.checklist_rounded),
                  title: const Text('Pre-drive checklist'),
                  value: _showPreDriveChecklist,
                  onChanged: (val) async {
                    setState(() => _showPreDriveChecklist = val);
                    await setShowPreDriveChecklist(val);
                  },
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
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Version'),
                  trailing: Text(
                    AppConfig.appVersion,
                    style: TextStyle(color: AppTheme.textSecondary),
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
    String query = '';
    final code = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final q = query.trim().toLowerCase();
          final filtered = q.isEmpty
              ? entries
              : entries.where((e) {
                  return e.value.stateName.toLowerCase().contains(q) ||
                      e.key.toLowerCase().contains(q);
                }).toList();

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: SizedBox(
              height: MediaQuery.of(ctx).size.height * 0.72,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: TextField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Search state or code (e.g. MA)',
                      ),
                      onChanged: (value) =>
                          setSheetState(() => query = value),
                    ),
                  ),
                  Expanded(
                    child: filtered.isEmpty
                        ? const Center(
                            child: Text(
                              'No matching states',
                              style: TextStyle(color: AppTheme.textMuted),
                            ),
                          )
                        : ListView.builder(
                            itemCount: filtered.length,
                            itemBuilder: (_, i) {
                              final e = filtered[i];
                              final selected =
                                  e.key == settingsProvider.activeStateCode;
                              return ListTile(
                                title: Text(e.value.stateName),
                                trailing: selected
                                    ? const Icon(
                                        Icons.check,
                                        color: AppTheme.interstateGreenBright,
                                      )
                                    : Text(
                                        e.key,
                                        style: const TextStyle(
                                          color: AppTheme.textMuted,
                                          fontSize: 13,
                                        ),
                                      ),
                                onTap: () => Navigator.pop(ctx, e.key),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (code != null) settingsProvider.updateStateCode(code);
  }
}
