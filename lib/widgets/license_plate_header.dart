import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/learner_profile.dart';
import '../theme/app_theme.dart';

/// Sleek, embossed license-plate inspired header strip for the active learner,
/// showing state code, learner name, plate code, and optional 6-month permit countdown.
class LicensePlateHeader extends StatelessWidget {
  final LearnerProfile learner;
  final String stateCode;
  final VoidCallback? onCustomizeVehicle;

  const LicensePlateHeader({
    super.key,
    required this.learner,
    required this.stateCode,
    this.onCustomizeVehicle,
  });

  String? _permitCountdownLabel() {
    final issued = learner.permitIssueDate;
    if (issued == null) return null;
    // Standard 6-month holding period (180 days)
    final eligibleDate = DateTime(issued.year, issued.month + 6, issued.day);
    final daysRemaining = eligibleDate.difference(DateTime.now()).inDays;
    if (daysRemaining <= 0) {
      return '6-Mo Hold Met';
    }
    return '${daysRemaining}d to Road Test';
  }

  @override
  Widget build(BuildContext context) {
    final countdown = _permitCountdownLabel();
    final isHoldMet = countdown == '6-Mo Hold Met';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.cockpitSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Row(
        children: [
          // Mini embossed license plate badge (State + '99-style corner tag)
          Container(
            width: 54,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F5),
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: Colors.black54, width: 1.2),
            ),
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      stateCode,
                      style: AppTheme.tabularStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.plateRed,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 2,
                  right: 3,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 3, vertical: 0.5),
                    decoration: BoxDecoration(
                      color: AppTheme.halogenAmber,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: const Text(
                      'LP',
                      style: TextStyle(
                        fontSize: 6.5,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  learner.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      learner.learnerCode,
                      style: AppTheme.tabularStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textMuted,
                        letterSpacing: 0.8,
                      ),
                    ),
                    if (countdown != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: (isHoldMet
                                  ? AppTheme.interstateGreen
                                  : AppTheme.halogenAmber)
                              .withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: (isHoldMet
                                    ? AppTheme.interstateGreenBright
                                    : AppTheme.halogenAmber)
                                .withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          countdown,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: isHoldMet
                                ? AppTheme.interstateGreenBright
                                : AppTheme.halogenAmber,
                          ),
                        ),
                      )
                    else if (learner.permitIssueDate != null)
                      Text(
                        'Permit: ${DateFormat.yMMMd().format(learner.permitIssueDate!)}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (onCustomizeVehicle != null)
            IconButton(
              onPressed: onCustomizeVehicle,
              icon: const Icon(Icons.directions_car_outlined, size: 22),
              color: AppTheme.textSecondary,
              tooltip: 'Customize Vehicle',
            ),
        ],
      ),
    );
  }
}
