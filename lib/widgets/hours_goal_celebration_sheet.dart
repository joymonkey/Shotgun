import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config/state_rules.dart';
import '../l10n/l10n_ext.dart';
import '../providers/drive_hours_provider.dart';
import '../providers/settings_provider.dart';
import '../services/pdf_export_service.dart';
import '../theme/app_theme.dart';

/// Returns true when the learner has met both the state's total supervised
/// driving hours requirement and (if mandated) its night-driving hours quota.
bool areRequiredHoursComplete({
  required int totalMinutes,
  required int nightMinutes,
  required StateRules rules,
}) {
  if (rules.totalHoursRequired <= 0) return false;
  final totalMet = totalMinutes >= rules.totalHoursRequired * 60;
  final nightMet = rules.nightHoursRequired <= 0 ||
      nightMinutes >= rules.nightHoursRequired * 60;
  return totalMet && nightMet;
}

/// Restrained, cockpit-native bottom sheet shown once when a logged drive
/// crosses the learner's state hour requirement.
Future<void> showHoursGoalCelebrationSheet(BuildContext context) async {
  final provider = context.read<DriveHoursProvider>();
  final settings = context.read<SettingsProvider>();
  final learner = provider.currentLearner;
  if (learner == null) return;

  final rules = settings.activeStateRules;
  final totalHours = provider.totalMinutes / 60.0;
  final nightHours = provider.totalNightMinutes / 60.0;
  final drivesCount = provider.logs.length;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppTheme.cockpitSurface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (sheetContext) => _HoursGoalCelebrationContent(
      learnerName: learner.name,
      rules: rules,
      totalHours: totalHours,
      nightHours: nightHours,
      drivesCount: drivesCount,
      onExportPdf: () async {
        final logs = provider.logs;
        if (logs.isEmpty) return;
        await PdfExportService.exportLogsToPdf(
          learner: learner,
          logs: logs,
          context: sheetContext,
          stateRules: rules,
          supervisors: provider.supervisors,
          isOfflineMode: settings.isOfflineMode,
        );
      },
    ),
  );
}

class _HoursGoalCelebrationContent extends StatefulWidget {
  final String learnerName;
  final StateRules rules;
  final double totalHours;
  final double nightHours;
  final int drivesCount;
  final Future<void> Function() onExportPdf;

  const _HoursGoalCelebrationContent({
    required this.learnerName,
    required this.rules,
    required this.totalHours,
    required this.nightHours,
    required this.drivesCount,
    required this.onExportPdf,
  });

  @override
  State<_HoursGoalCelebrationContent> createState() =>
      _HoursGoalCelebrationContentState();
}

class _HoursGoalCelebrationContentState
    extends State<_HoursGoalCelebrationContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _badgeScale;
  late final Animation<double> _ringScale;
  late final Animation<double> _ringOpacity;
  bool _isExporting = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );
    _badgeScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
    );
    _ringScale = Tween<double>(begin: 0.75, end: 1.55).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _ringOpacity = Tween<double>(begin: 0.55, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.25, 1.0, curve: Curves.easeOut),
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleExport() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);
    try {
      await widget.onExportPdf();
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rules = widget.rules;
    final hasNightReq = rules.nightHoursRequired > 0;
    final bodyText = hasNightReq
        ? l10n.goalReachedBodyWithNight(
            widget.learnerName,
            rules.totalHoursRequired,
            rules.nightHoursRequired,
            rules.stateName,
          )
        : l10n.goalReachedBodyNoNight(
            widget.learnerName,
            rules.totalHoursRequired,
            rules.stateName,
          );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.hairlineBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Subtle animated interstate-green arrival emblem
            Center(
              child: SizedBox(
                width: 84,
                height: 84,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        Transform.scale(
                          scale: _ringScale.value,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppTheme.interstateGreenBright
                                    .withValues(alpha: _ringOpacity.value),
                                width: 2.0,
                              ),
                            ),
                          ),
                        ),
                        Transform.scale(
                          scale: 0.72 + (0.28 * _badgeScale.value),
                          child: child,
                        ),
                      ],
                    );
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppTheme.interstateGreen,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.85),
                        width: 1.6,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.interstateGreenBright
                              .withValues(alpha: 0.35),
                          blurRadius: 16,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 34,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            Text(
              l10n.goalReachedBadge,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
                color: AppTheme.interstateGreenBright,
              ),
            ),
            const SizedBox(height: 6),

            Text(
              l10n.goalReachedTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 10),

            Text(
              bodyText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 18),

            // Compact 2-column summary bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.asphaltDeep,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.hairlineBorder),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _StatCell(
                      icon: Icons.schedule_rounded,
                      iconColor: AppTheme.interstateGreenBright,
                      label: l10n.goalReachedTotalLabel,
                      value:
                          '${widget.totalHours.toStringAsFixed(1)} / ${rules.totalHoursRequired}h',
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 32,
                    color: AppTheme.hairlineBorder,
                  ),
                  Expanded(
                    child: hasNightReq
                        ? _StatCell(
                            icon: Icons.nightlight_round,
                            iconColor: AppTheme.halogenAmber,
                            label: l10n.goalReachedNightLabel,
                            value:
                                '${widget.nightHours.toStringAsFixed(1)} / ${rules.nightHoursRequired}h',
                          )
                        : _StatCell(
                            icon: Icons.directions_car_outlined,
                            iconColor: AppTheme.halogenAmber,
                            label: l10n.goalReachedDrivesLabel,
                            value: '${widget.drivesCount}',
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _isExporting ? null : _handleExport,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.interstateGreen,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: _isExporting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.picture_as_pdf_outlined, size: 20),
              label: Text(
                l10n.goalReachedExportPdf,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                minimumSize: const Size(double.infinity, 44),
                foregroundColor: AppTheme.textSecondary,
              ),
              child: Text(
                l10n.commonDone,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatCell({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: iconColor),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTheme.tabularStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}
