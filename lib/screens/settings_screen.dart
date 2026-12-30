import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';
import '../l10n/l10n_ext.dart';
import '../main.dart';
import '../theme/app_theme.dart';
import '../providers/active_drive_provider.dart';
import '../providers/curriculum_provider.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../config/state_rules.dart';
import '../data/curriculum_data.dart';
import '../services/pdf_export_service.dart';
import '../services/shotgun_backup_service.dart';
import '../widgets/pre_drive_checklist_sheet.dart';
import '../widgets/shotgun_intro_splash.dart';
import '../widgets/shotgun_logo.dart';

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

    final l10n = context.l10n;
    final result = await showDialog<Map<String, int>>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.settingsEditTargetHoursTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: totalController,
                decoration: InputDecoration(
                  labelText: l10n.settingsTotalSupervisedHours,
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nightController,
                decoration: InputDecoration(
                  labelText: l10n.settingsNightDrivingHours,
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.commonCancel),
            ),
            ElevatedButton(
              onPressed: () {
                final total = int.tryParse(totalController.text.trim());
                final night = int.tryParse(nightController.text.trim());
                if (total != null && night != null) {
                  Navigator.pop(context, {'total': total, 'night': night});
                }
              },
              child: Text(l10n.commonSave),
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

    final l10n = context.l10n;
    final newName = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.settingsEditLearnerNameTitle),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: l10n.onboardingLearnerNameHint),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.commonCancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: Text(l10n.commonSave),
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

    final l10n = context.l10n;
    final newName = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.settingsAddNewLearnerTitle),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: l10n.settingsAddNewLearnerHint),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.commonCancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: Text(l10n.commonAdd),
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
    final l10n = context.l10n;
    final currentName = provider.currentLearner?.name ?? l10n.settingsThisLearner;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.settingsDeleteLearnerTitle),
          content: Text(l10n.settingsDeleteLearnerBody(currentName)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.commonCancel),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.commonDelete),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      await provider.deleteCurrentLearner();
      if (mounted &&
          context.read<DriveHoursProvider>().currentLearner == null) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const RootWrapper()),
          (route) => false,
        );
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
    final l10n = context.l10n;
    String typed = '';
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final upper = typed.trim().toUpperCase();
            final canWipe = upper == 'DELETE' ||
                upper == l10n.settingsWipeConfirmKeyword.toUpperCase();
            return AlertDialog(
              title: Text(l10n.settingsWipeDialogTitle),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.settingsWipeDialogBody),
                  const SizedBox(height: 14),
                  TextField(
                    autofocus: true,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      labelText: l10n.settingsWipeConfirmLabel,
                      hintText: l10n.settingsWipeConfirmKeyword,
                    ),
                    onChanged: (value) =>
                        setDialogState(() => typed = value),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l10n.commonCancel),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.plateRed,
                    foregroundColor: Colors.white,
                  ),
                  onPressed:
                      canWipe ? () => Navigator.pop(context, true) : null,
                  child: Text(l10n.settingsWipeButton),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirm == true && mounted) {
      await context.read<ActiveDriveProvider>().discardTracking();
      if (!mounted) return;
      await context.read<DriveHoursProvider>().wipeData();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const RootWrapper()),
          (route) => false,
        );
      }
    }
  }

  Future<void> _exportShotgunBackup() async {
    final driveProvider = context.read<DriveHoursProvider>();
    final learner = driveProvider.currentLearner;

    if (learner == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.settingsNoLearnerBackup),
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
        SnackBar(
          content: Text(context.l10n.settingsSelectLearnerFirst),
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
            context.l10n.settingsMergedBackup(
              result.drivesAdded,
              result.drivesUpdated,
              result.evaluationsMerged,
            ),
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

    final l10n = context.l10n;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.settingsYourNameTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: l10n.settingsNameLabel,
                hintText: l10n.settingsNameHint,
              ),
              textCapitalization: TextCapitalization.words,
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: initialsController,
              decoration: InputDecoration(
                labelText: l10n.settingsInitialsLabel,
                hintText: l10n.settingsInitialsHint,
              ),
              textCapitalization: TextCapitalization.characters,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.commonSave),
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
        SnackBar(content: Text(context.l10n.settingsNoLogsPdf)),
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

  String _languageSubtitle(BuildContext context, String? localeCode) {
    final l10n = context.l10n;
    final activeCode = localeCode ?? context.activeLocale.languageCode;
    switch (activeCode) {
      case 'es':
        return l10n.settingsLanguageSpanish;
      case 'pt':
        return l10n.settingsLanguagePortuguese;
      case 'fr':
        return l10n.settingsLanguageFrench;
      default:
        return l10n.settingsLanguageEnglish;
    }
  }

  Future<void> _pickLanguage(SettingsProvider settingsProvider) async {
    final l10n = context.l10n;
    final activeCode =
        settingsProvider.localeCode ?? context.activeLocale.languageCode;
    final options = <(String, String)>[
      ('en', l10n.settingsLanguageEnglish),
      ('es', l10n.settingsLanguageSpanish),
      ('pt', l10n.settingsLanguagePortuguese),
      ('fr', l10n.settingsLanguageFrench),
    ];

    final chosen = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            for (final (code, label) in options)
              ListTile(
                title: Text(label),
                trailing: activeCode == code
                    ? const Icon(
                        Icons.check,
                        color: AppTheme.interstateGreenBright,
                      )
                    : null,
                onTap: () => Navigator.pop(ctx, code),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );

    if (chosen != null && mounted) {
      await settingsProvider.updateLocaleCode(chosen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !widget.embeddedInTab,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ShotgunLogo(size: 28),
            const SizedBox(width: 10),
            Text(l10n.navSettings),
          ],
        ),
      ),
      body: Consumer2<DriveHoursProvider, SettingsProvider>(
        builder: (context, driveProvider, settingsProvider, _) {
          final rules = settingsProvider.activeStateRules;
          final hoursSummary = rules.totalHoursRequired > 0
              ? '${l10n.coachTotalHrsTotal(rules.totalHoursRequired)}'
                    '${rules.nightHoursRequired > 0 ? ' · ${l10n.coachNightHrsShort(rules.nightHoursRequired)}' : ''}'
              : l10n.coachNoRequiredHours;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              _section(l10n.settingsSectionProfile, [
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(l10n.settingsYouSupervisor),
                  subtitle: Text(
                    driveProvider.defaultSupervisor?.name ?? l10n.commonNotSet,
                  ),
                  trailing: const Icon(Icons.edit_outlined, size: 18),
                  onTap: _editSupervisorDialog,
                ),
                ListTile(
                  leading: const Icon(Icons.school_outlined),
                  title: Text(l10n.settingsLearner),
                  subtitle: Text(
                    driveProvider.currentLearner?.name ?? l10n.commonNotSet,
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
                      PopupMenuItem(
                          value: 'rename', child: Text(l10n.settingsRenameLearner)),
                      PopupMenuItem(
                          value: 'add', child: Text(l10n.settingsAddAnotherLearner)),
                      if (driveProvider.allLearners.length > 1)
                        PopupMenuItem(
                            value: 'delete', child: Text(l10n.settingsDeleteLearnerMenu)),
                    ],
                  ),
                ),
                if (driveProvider.allLearners.length > 1)
                  ListTile(
                    leading: const Icon(Icons.swap_horiz),
                    title: Text(l10n.settingsSwitchLearner),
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
                  title: Text(l10n.settingsState),
                  subtitle: Text(rules.stateName),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _pickState(settingsProvider),
                ),
                ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: Text(l10n.settingsPermitIssueDate),
                  subtitle: Text(
                    driveProvider.currentLearner?.permitIssueDate != null
                        ? DateFormat.yMMMd(context.localeTag).format(
                            driveProvider.currentLearner!.permitIssueDate!)
                        : l10n.commonNotSet,
                  ),
                  trailing: const Icon(Icons.calendar_today_outlined, size: 18),
                  onTap: _selectPermitIssueDate,
                ),
                ListTile(
                  leading: const Icon(Icons.translate_outlined),
                  title: Text(l10n.settingsLanguage),
                  subtitle: Text(
                    _languageSubtitle(context, settingsProvider.localeCode),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _pickLanguage(settingsProvider),
                ),
              ]),
              _section(l10n.settingsSectionDrivingGoals, [
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: Text(l10n.settingsTargetHours),
                  subtitle: Text(hoursSummary),
                  trailing: const Icon(Icons.edit_outlined, size: 18),
                  onTap: () => _editTargetHours(settingsProvider),
                ),
                ListTile(
                  leading: const Icon(Icons.nights_stay_outlined),
                  title: Text(l10n.settingsNightStarts),
                  trailing:
                      Text(settingsProvider.nightTimeStart.format(context)),
                  onTap: () => _selectTime(context, true),
                ),
                ListTile(
                  leading: const Icon(Icons.wb_sunny_outlined),
                  title: Text(l10n.settingsNightEnds),
                  trailing: Text(settingsProvider.nightTimeEnd.format(context)),
                  onTap: () => _selectTime(context, false),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Text(
                    l10n.settingsNightWindowHelper,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                      height: 1.35,
                    ),
                  ),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.checklist_rounded),
                  title: Text(l10n.settingsPreDriveChecklist),
                  value: _showPreDriveChecklist,
                  onChanged: (val) async {
                    setState(() => _showPreDriveChecklist = val);
                    await setShowPreDriveChecklist(val);
                  },
                ),
              ]),
              _section(l10n.settingsSectionBackupExport, [
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined),
                  title: Text(l10n.logbookMenuPdf),
                  onTap: _exportPdf,
                ),
                ListTile(
                  leading: const Icon(Icons.backup_outlined),
                  title: Text(l10n.logbookMenuBackup),
                  subtitle: Text(l10n.settingsBackupSubtitle),
                  onTap: _exportShotgunBackup,
                ),
                ListTile(
                  leading: const Icon(Icons.merge_type),
                  title: Text(l10n.logbookMenuRestore),
                  onTap: _importShotgunBackup,
                ),
              ]),
              _section(l10n.settingsSectionAbout, [
                ListTile(
                  leading: const Icon(Icons.account_balance_outlined),
                  title: Text(l10n.settingsStateDmv(rules.stateName)),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => launchUrl(
                    Uri.parse(rules.officialAgencyUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.language_outlined),
                  title: Text(l10n.settingsWebsiteGuide),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => launchUrl(
                    Uri.parse(AppConfig.websiteUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: Text(l10n.settingsPrivacyPolicy),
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
                    title: Text(l10n.settingsCurriculumSources),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    children: CurriculumData.attributionsForLocale(
                      context.activeLocale,
                    ).map((attr) {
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
                ListTile(
                  leading: const ShotgunLogo(size: 38),
                  title: Text(
                    AppConfig.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(AppConfig.publisherName),
                  trailing: const Icon(
                    Icons.play_circle_outline,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  onTap: () {
                    showGeneralDialog<void>(
                      context: context,
                      barrierDismissible: true,
                      barrierLabel: 'Close',
                      barrierColor: AppTheme.asphaltDeep,
                      transitionDuration: const Duration(milliseconds: 120),
                      pageBuilder: (dialogCtx, _, _) => ShotgunIntroSplash(
                        onFinished: () {
                          if (dialogCtx.mounted) {
                            Navigator.of(dialogCtx).pop();
                          }
                        },
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(l10n.settingsVersion),
                  trailing: const Text(
                    AppConfig.appVersion,
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                  child: Text(
                    l10n.settingsIndependentDisclaimer(AppConfig.publisherName),
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ),
              ]),
              _section(l10n.settingsSectionDangerZone, [
                ListTile(
                  leading: const Icon(
                    Icons.delete_forever_outlined,
                    color: AppTheme.plateRed,
                  ),
                  title: Text(
                    l10n.settingsWipeAllData,
                    style: const TextStyle(color: AppTheme.plateRed),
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
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: context.l10n.settingsSearchStateHint,
                      ),
                      onChanged: (value) =>
                          setSheetState(() => query = value),
                    ),
                  ),
                  Expanded(
                    child: filtered.isEmpty
                        ? Center(
                            child: Text(
                              context.l10n.settingsNoMatchingStates,
                              style: const TextStyle(color: AppTheme.textMuted),
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.only(
                              bottom: MediaQuery.paddingOf(ctx).bottom + 16,
                            ),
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
