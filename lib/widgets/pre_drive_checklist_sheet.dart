import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n_ext.dart';
import '../theme/app_theme.dart';

const String _kShowPreDriveChecklist = 'show_predrive_checklist';

Future<bool> getShowPreDriveChecklist() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(_kShowPreDriveChecklist) ?? true;
}

Future<void> setShowPreDriveChecklist(bool show) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_kShowPreDriveChecklist, show);
}

/// Shows the optional 5-item cockpit pre-drive checklist if enabled in
/// preferences. Returns `true` to start the drive, or `false` if dismissed.
Future<bool> showPreDriveChecklistIfEnabled(BuildContext context) async {
  final show = await getShowPreDriveChecklist();
  if (!show || !context.mounted) return true;

  final l10n = context.l10n;
  final items = [
    (Icons.event_seat_outlined, l10n.checklistItemSeat),
    (Icons.flip_outlined, l10n.checklistItemMirrors),
    (Icons.airline_seat_recline_normal_outlined, l10n.checklistItemSeatbelts),
    (Icons.highlight_outlined, l10n.checklistItemLights),
    (Icons.phonelink_erase_outlined, l10n.checklistItemPhone),
  ];

  final checked = List<bool>.filled(items.length, false);
  bool skipNextTime = false;

  final proceed = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheetState) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.checklist_rounded,
                      color: AppTheme.interstateGreenBright,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.checklistTitle,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: Text(l10n.commonSkip),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                for (var i = 0; i < items.length; i++)
                  CheckboxListTile(
                    value: checked[i],
                    onChanged: (v) =>
                        setSheetState(() => checked[i] = v ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    activeColor: AppTheme.interstateGreen,
                    secondary: Icon(
                      items[i].$1,
                      size: 19,
                      color: checked[i]
                          ? AppTheme.interstateGreenBright
                          : AppTheme.textMuted,
                    ),
                    title: Text(
                      items[i].$2,
                      style: TextStyle(
                        fontSize: 14,
                        color: checked[i]
                            ? AppTheme.textSecondary
                            : AppTheme.textPrimary,
                        decoration: checked[i]
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                const Divider(height: 16),
                CheckboxListTile(
                  value: skipNextTime,
                  onChanged: (v) =>
                      setSheetState(() => skipNextTime = v ?? false),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    l10n.checklistDontShow,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(ctx, true),
                  icon: const Icon(Icons.play_arrow_rounded, size: 22),
                  label: Text(l10n.checklistStartTimer),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );

  if (proceed == true && skipNextTime) {
    await setShowPreDriveChecklist(false);
  }
  return proceed == true;
}
