import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../config/license_path.dart';
import '../config/state_rules.dart';
import '../l10n/l10n_ext.dart';
import '../theme/app_theme.dart';
import '../utils/time_utils.dart';

/// Vertical stepper showing the state's permit-to-license path and where the
/// learner currently is.
class LicenseRoadmapCard extends StatelessWidget {
  final StateRules rules;
  final double hoursLogged;
  final double nightHoursLogged;
  final DateTime? permitIssueDate;

  const LicenseRoadmapCard({
    super.key,
    required this.rules,
    required this.hoursLogged,
    this.nightHoursLogged = 0.0,
    required this.permitIssueDate,
  });

  DateTime? get _eligibleDate {
    final path = licensePathFor(rules.stateCode);
    final p = permitIssueDate;
    if (p == null || path.holdingMonths == 0) return null;
    return DateTime(p.year, p.month + path.holdingMonths, p.day);
  }

  int get _currentStep {
    final path = licensePathFor(rules.stateCode);
    final totalDone =
        rules.totalHoursRequired > 0 && hoursLogged >= rules.totalHoursRequired;
    final nightDone = rules.nightHoursRequired <= 0 ||
        nightHoursLogged >= rules.nightHoursRequired;
    final hoursDone = totalDone && nightDone;
    final holdDone =
        path.holdingMonths == 0 ||
        (_eligibleDate != null && !_eligibleDate!.isAfter(DateTime.now()));
    if (hoursDone && holdDone) return 2;
    if (permitIssueDate != null || hoursLogged > 0) return 1;
    return 0;
  }

  String? _liveStatus(BuildContext context, int index) {
    if (index != LicensePath.practiceIndex || index != _currentStep) {
      return null;
    }
    final l10n = context.l10n;
    final parts = <String>[];
    if (rules.totalHoursRequired > 0) {
      parts.add(l10n.roadmapHoursOf(hoursLogged.floor(), rules.totalHoursRequired));
    }
    if (rules.nightHoursRequired > 0 &&
        nightHoursLogged < rules.nightHoursRequired) {
      final remainingNight =
          (rules.nightHoursRequired - nightHoursLogged).clamp(0.01, 999.0);
      parts.add(
        l10n.roadmapNightRemainingLower(
          TimeUtils.formatHoursNumber(remainingNight),
        ),
      );
    }
    final date = _eligibleDate;
    if (date != null) {
      parts.add(
        date.isAfter(DateTime.now())
            ? l10n.roadmapTestEligibleLower(
                DateFormat.yMMMd(context.localeTag).format(date),
              )
            : l10n.roadmapPermitHoldCompleteLower,
      );
    }
    return parts.isEmpty ? null : parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final path = licensePathFor(rules.stateCode, locale: context.activeLocale);
    final current = _currentStep;

    final currentStepTitle = path.steps[current].title;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          leading: const Icon(
            Icons.route_outlined,
            color: AppTheme.interstateGreenBright,
            size: 20,
          ),
          title: Text(
            context.l10n.roadmapCardTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            context.l10n.roadmapStepProgress(
              current + 1,
              path.steps.length,
              currentStepTitle,
            ),
            style: const TextStyle(
              fontSize: 12.5,
              color: AppTheme.textSecondary,
            ),
          ),
          children: [
            for (var i = 0; i < path.steps.length; i++)
              _StepRow(
                step: path.steps[i],
                index: i,
                isLast: i == path.steps.length - 1,
                state: i < current
                    ? _StepState.done
                    : (i == current ? _StepState.current : _StepState.upcoming),
                liveStatus: _liveStatus(context, i),
              ),
            if (!hasStateSpecificPath(rules.stateCode))
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  context.l10n.roadmapGeneralOutline(rules.stateName),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textMuted,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

enum _StepState { done, current, upcoming }

class _StepRow extends StatelessWidget {
  final LicenseStep step;
  final int index;
  final bool isLast;
  final _StepState state;
  final String? liveStatus;

  const _StepRow({
    required this.step,
    required this.index,
    required this.isLast,
    required this.state,
    required this.liveStatus,
  });

  @override
  Widget build(BuildContext context) {
    final isCurrent = state == _StepState.current;
    final isDone = state == _StepState.done;
    final accent = isDone || isCurrent
        ? AppTheme.interstateGreenBright
        : AppTheme.textMuted;

    final marker = Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDone
            ? AppTheme.interstateGreen
            : (isCurrent
                  ? AppTheme.interstateGreen.withValues(alpha: 0.2)
                  : null),
        border: Border.all(color: accent, width: 1.5),
      ),
      alignment: Alignment.center,
      child: isDone
          ? const Icon(Icons.check, size: 15, color: Colors.white)
          : Text(
              '${index + 1}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: accent,
              ),
            ),
    );

    final titleRow = Text(
      step.title,
      style: TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        color: state == _StepState.upcoming
            ? AppTheme.textSecondary
            : AppTheme.textPrimary,
      ),
    );

    final summary = Text(
      step.summary,
      style: const TextStyle(
        fontSize: 12.5,
        color: AppTheme.textSecondary,
        height: 1.35,
      ),
    );

    final Widget body;
    if (step.details.isEmpty) {
      body = Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [titleRow, const SizedBox(height: 2), summary, ..._live()],
        ),
      );
    } else {
      body = Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(bottom: 10),
          expandedAlignment: Alignment.centerLeft,
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          initiallyExpanded: isCurrent,
          dense: true,
          title: titleRow,
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [const SizedBox(height: 2), summary, ..._live()],
          ),
          children: [
            for (final d in step.details)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '•  ',
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                    Expanded(
                      child: Text(
                        d,
                        style: const TextStyle(
                          fontSize: 12.5,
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
      );
    }

    // Stack (not IntrinsicHeight) so the connector line tracks the animated
    // height of the ExpansionTile.
    return Stack(
      children: [
        if (!isLast)
          Positioned(
            left: 12,
            top: 28,
            bottom: 2,
            width: 2,
            child: ColoredBox(
              color: isDone ? AppTheme.interstateGreen : AppTheme.hairlineBorder,
            ),
          ),
        Positioned(left: 0, top: 0, child: marker),
        Padding(
          padding: const EdgeInsets.only(left: 38),
          child: body,
        ),
      ],
    );
  }

  List<Widget> _live() => liveStatus == null
      ? const []
      : [
          const SizedBox(height: 4),
          Text(
            liveStatus!,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.halogenAmber,
            ),
          ),
        ];
}
