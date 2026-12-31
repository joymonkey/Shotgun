import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../config/state_rules.dart';
import '../l10n/l10n_ext.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../services/pdf_export_service.dart';
import '../theme/app_theme.dart';

class PdfExportDialogResult {
  final String learnerName;
  final DateTime? permitIssueDate;
  final bool includeInitialsColumn;

  const PdfExportDialogResult({
    required this.learnerName,
    this.permitIssueDate,
    required this.includeInitialsColumn,
  });
}

/// Shows a pre-export confirmation dialog allowing the user to verify/edit
/// the learner's full name and optional permit issue date, and toggle the
/// blank write-in `Initials` column (pre-set from
/// [stateRules.requiresPerDriveInitials]).
Future<PdfExportDialogResult?> showPdfExportConfirmDialog({
  required BuildContext context,
  required String initialLearnerName,
  DateTime? initialPermitIssueDate,
  required StateRules stateRules,
}) {
  return showDialog<PdfExportDialogResult>(
    context: context,
    builder: (dialogContext) => _PdfExportConfirmDialog(
      initialLearnerName: initialLearnerName,
      initialPermitIssueDate: initialPermitIssueDate,
      stateRules: stateRules,
    ),
  );
}

/// Shared flow used by all PDF export entry points (Logbook, Settings, Home,
/// Goal Reached sheet). Prompts the user to verify the learner name and
/// optional permit issue date, choose whether to include the blank `Initials`
/// column, saves any profile edits, and launches the PDF print/share sheet.
Future<void> confirmAndExportPdf(
  BuildContext context, {
  String? emptyLogsMessage,
}) async {
  final driveProvider = context.read<DriveHoursProvider>();
  final settings = context.read<SettingsProvider>();
  final learner = driveProvider.currentLearner;
  final logs = driveProvider.logs;

  if (learner == null || logs.isEmpty) {
    if (emptyLogsMessage != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(emptyLogsMessage)),
      );
    }
    return;
  }

  final rules = settings.activeStateRules;
  final result = await showPdfExportConfirmDialog(
    context: context,
    initialLearnerName: learner.name,
    initialPermitIssueDate: learner.permitIssueDate,
    stateRules: rules,
  );
  if (result == null || !context.mounted) return;

  final nameChanged = result.learnerName != learner.name;
  final dateChanged = result.permitIssueDate != learner.permitIssueDate;
  var exportLearner = learner;
  if (nameChanged || dateChanged) {
    await driveProvider.updateLearnerDetails(
      name: nameChanged ? result.learnerName : null,
      permitIssueDate: result.permitIssueDate,
      clearPermitIssueDate: dateChanged && result.permitIssueDate == null,
    );
    exportLearner = driveProvider.currentLearner ??
        learner.copyWith(
          name: result.learnerName,
          permitIssueDate: result.permitIssueDate,
          clearPermitIssueDate: result.permitIssueDate == null,
        );
  }
  if (!context.mounted) return;

  await PdfExportService.exportLogsToPdf(
    learner: exportLearner,
    logs: driveProvider.logs,
    context: context,
    stateRules: rules,
    supervisors: driveProvider.supervisors,
    isOfflineMode: settings.isOfflineMode,
    includeInitialsColumn: result.includeInitialsColumn,
  );
}

class _PdfExportConfirmDialog extends StatefulWidget {
  final String initialLearnerName;
  final DateTime? initialPermitIssueDate;
  final StateRules stateRules;

  const _PdfExportConfirmDialog({
    required this.initialLearnerName,
    this.initialPermitIssueDate,
    required this.stateRules,
  });

  @override
  State<_PdfExportConfirmDialog> createState() =>
      _PdfExportConfirmDialogState();
}

class _PdfExportConfirmDialogState extends State<_PdfExportConfirmDialog> {
  late final TextEditingController _nameController;
  DateTime? _permitIssueDate;
  late bool _includeInitials;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialLearnerName);
    _permitIssueDate = widget.initialPermitIssueDate;
    _includeInitials = widget.stateRules.requiresPerDriveInitials;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickPermitIssueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _permitIssueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      setState(() => _permitIssueDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rules = widget.stateRules;
    final canExport = _nameController.text.trim().isNotEmpty;

    return AlertDialog(
      title: Text(l10n.pdfExportDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.pdfExportLearnerNameLabel,
                helperText: l10n.pdfExportLearnerNameHelper,
                helperMaxLines: 2,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: _pickPermitIssueDate,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.asphaltDeep,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.hairlineBorder),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: AppTheme.textSecondary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.pdfExportPermitDateLabel,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _permitIssueDate != null
                                ? DateFormat.yMMMd(context.localeTag)
                                    .format(_permitIssueDate!)
                                : l10n.pdfExportPermitDateBlankHint,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: _permitIssueDate != null
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: _permitIssueDate != null
                                  ? AppTheme.textPrimary
                                  : AppTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_permitIssueDate != null)
                      IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        color: AppTheme.textSecondary,
                        tooltip: l10n.pdfExportClearDateTooltip,
                        constraints: const BoxConstraints(),
                        padding: const EdgeInsets.all(4),
                        visualDensity: VisualDensity.compact,
                        onPressed: () =>
                            setState(() => _permitIssueDate = null),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              value: _includeInitials,
              title: Text(
                l10n.pdfExportIncludeInitialsTitle,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                rules.requiresPerDriveInitials
                    ? l10n.pdfExportInitialsStateRequired(rules.stateName)
                    : l10n.pdfExportInitialsStateOptional(rules.stateName),
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
              onChanged: (value) => setState(() => _includeInitials = value),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.asphaltDeep,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.hairlineBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppTheme.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.pdfExportEditReminder,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonCancel),
        ),
        ElevatedButton(
          onPressed: canExport
              ? () => Navigator.pop(
                    context,
                    PdfExportDialogResult(
                      learnerName: _nameController.text.trim(),
                      permitIssueDate: _permitIssueDate,
                      includeInitialsColumn: _includeInitials,
                    ),
                  )
              : null,
          child: Text(l10n.pdfExportConfirmButton),
        ),
      ],
    );
  }
}
