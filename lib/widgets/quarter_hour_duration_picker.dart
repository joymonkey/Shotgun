import 'package:flutter/material.dart';
import '../l10n/l10n_ext.dart';
import '../theme/app_theme.dart';
import '../utils/time_utils.dart';

/// Shared dark-slate quarter-hour (0.25 hr / 15-minute) duration picker used on
/// `DriveSummaryScreen` and `ManualAddLogScreen`.
class QuarterHourDurationPicker extends StatelessWidget {
  static const int stepMinutes = 15;

  final int dayMinutes;
  final int nightMinutes;
  final void Function(int dayMinutes, int nightMinutes) onChanged;
  final int? actualMinutes;
  final int? actualElapsedSeconds;
  final int? legacyOriginalMinutes;
  final String? helperText;

  const QuarterHourDurationPicker({
    super.key,
    required this.dayMinutes,
    required this.nightMinutes,
    required this.onChanged,
    this.actualMinutes,
    this.actualElapsedSeconds,
    this.legacyOriginalMinutes,
    this.helperText,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final totalMinutes = dayMinutes + nightMinutes;
    final totalHoursStr = TimeUtils.formatDecimalHours(totalMinutes);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header summary card
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.cockpitSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.hairlineBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (actualMinutes != null) ...[
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.timer_outlined,
                          size: 16,
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            actualMinutes == 0 && (actualElapsedSeconds ?? 0) > 0
                                ? l10n.summaryActualDriveUnderOneMin
                                : l10n.summaryActualDriveMinutes(actualMinutes!),
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      l10n.summaryLoggedHours(totalHoursStr),
                      key: const Key('logged_hours_total'),
                      style: AppTheme.tabularStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.interstateGreenBright,
                      ),
                    ),
                  ],
                ),
              ] else ...[
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    Text(
                      l10n.manualDurationHoursLabel,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      l10n.quarterHourTotalLabel(totalHoursStr),
                      key: const Key('logged_hours_total'),
                      style: AppTheme.tabularStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.interstateGreenBright,
                      ),
                    ),
                  ],
                ),
              ],
              if (legacyOriginalMinutes != null) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.halogenAmber.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppTheme.halogenAmber.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 16,
                        color: AppTheme.halogenAmber,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.manualLegacyRoundedNote(
                            legacyOriginalMinutes!,
                            TimeUtils.formatDecimalHours(
                              TimeUtils.roundUpToQuarterHourMinutes(
                                legacyOriginalMinutes!,
                              ),
                            ),
                          ),
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textPrimary,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (helperText != null && helperText!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  helperText!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textMuted,
                    height: 1.3,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Day Hours Stepper Card
        _buildStepperCard(
          context: context,
          icon: Icons.wb_sunny_outlined,
          accentColor: AppTheme.interstateGreenBright,
          label: l10n.summaryDayHours,
          minutes: dayMinutes,
          decrementKey: const Key('day_decrement'),
          valueKey: const Key('day_hours_value'),
          incrementKey: const Key('day_increment'),
          onSelectMinutes: (newDay) => onChanged(newDay, nightMinutes),
        ),
        const SizedBox(height: 8),

        // Night Hours Stepper Card
        _buildStepperCard(
          context: context,
          icon: Icons.nightlight_outlined,
          accentColor: AppTheme.halogenAmber,
          label: l10n.summaryNightHours,
          minutes: nightMinutes,
          decrementKey: const Key('night_decrement'),
          valueKey: const Key('night_hours_value'),
          incrementKey: const Key('night_increment'),
          onSelectMinutes: (newNight) => onChanged(dayMinutes, newNight),
        ),
      ],
    );
  }

  Widget _buildStepperCard({
    required BuildContext context,
    required IconData icon,
    required Color accentColor,
    required String label,
    required int minutes,
    required Key decrementKey,
    required Key valueKey,
    required Key incrementKey,
    required ValueChanged<int> onSelectMinutes,
  }) {
    final hoursStr = TimeUtils.formatDecimalHours(minutes);
    final canDecrement = minutes >= stepMinutes;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.cockpitSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: minutes > 0
              ? accentColor.withValues(alpha: 0.45)
              : AppTheme.hairlineBorder,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: accentColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
            ),
          ),
          const SizedBox(width: 8),
          _StepperButton(
            key: decrementKey,
            icon: Icons.remove,
            enabled: canDecrement,
            accentColor: accentColor,
            tooltip: '-0.25h',
            onTap: () => onSelectMinutes(
              (minutes - stepMinutes).clamp(0, 24 * 60),
            ),
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 72),
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              '$hoursStr hrs',
              key: valueKey,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: AppTheme.tabularStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          _StepperButton(
            key: incrementKey,
            icon: Icons.add,
            enabled: true,
            accentColor: accentColor,
            tooltip: '+0.25h',
            onTap: () => onSelectMinutes(minutes + stepMinutes),
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final Color accentColor;
  final String tooltip;
  final VoidCallback onTap;

  const _StepperButton({
    super.key,
    required this.icon,
    required this.enabled,
    required this.accentColor,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: enabled ? AppTheme.cockpitElevated : AppTheme.asphaltDeep,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Tooltip(
          message: tooltip,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: enabled
                    ? accentColor.withValues(alpha: 0.45)
                    : AppTheme.hairlineBorder,
              ),
            ),
            child: Icon(
              icon,
              size: 22,
              color: enabled ? accentColor : AppTheme.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}
