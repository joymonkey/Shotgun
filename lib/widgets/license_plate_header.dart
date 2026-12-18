import 'package:flutter/material.dart';
import '../config/state_plate_styles.dart';
import '../l10n/l10n_ext.dart';
import '../models/learner_profile.dart';
import '../theme/app_theme.dart';

/// Sleek, embossed license-plate inspired header strip for the active learner,
/// showing state code, learner name, plate code, and optional 6-month permit countdown.
class LicensePlateHeader extends StatelessWidget {
  final LearnerProfile learner;
  final String stateCode;
  final String stateName;
  final VoidCallback? onCustomizeVehicle;

  const LicensePlateHeader({
    super.key,
    required this.learner,
    required this.stateCode,
    required this.stateName,
    this.onCustomizeVehicle,
  });

  (String, bool)? _permitCountdown(BuildContext context) {
    final issued = learner.permitIssueDate;
    if (issued == null) return null;
    // Standard 6-month holding period (180 days)
    final eligibleDate = DateTime(issued.year, issued.month + 6, issued.day);
    final daysRemaining = eligibleDate.difference(DateTime.now()).inDays;
    if (daysRemaining <= 0) {
      return (context.l10n.plateHoldMet, true);
    }
    return (context.l10n.plateDaysToRoadTest(daysRemaining), false);
  }

  @override
  Widget build(BuildContext context) {
    final countdownData = _permitCountdown(context);
    final countdown = countdownData?.$1;
    final isHoldMet = countdownData?.$2 ?? false;
    final plateStyle = getStatePlateStyle(stateCode);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppTheme.cockpitSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.hairlineBorder),
      ),
      child: Row(
        children: [
          // State-authentic mini embossed license plate badge
          Container(
            width: 56,
            height: 40,
            decoration: BoxDecoration(
              color: plateStyle.backgroundColor,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: plateStyle.borderColor, width: 1.2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5.8),
              child: Stack(
                children: [
                  if (plateStyle.topBandColor != null)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: 8,
                      child: Container(color: plateStyle.topBandColor),
                    ),
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: plateStyle.topBandColor != null ? 6 : 3,
                      ),
                      child: Text(
                        stateCode,
                        style: AppTheme.tabularStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: plateStyle.textColor,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 2,
                    right: 3,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 3, vertical: 0.5),
                      decoration: BoxDecoration(
                        color: plateStyle.stickerColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Text(
                        'LP',
                        style: TextStyle(
                          fontSize: 6.5,
                          fontWeight: FontWeight.w900,
                          color: plateStyle.stickerTextColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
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
                      context.l10n.plateStateLearner(stateName),
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w500,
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
              tooltip: context.l10n.plateCustomizeVehicleTooltip,
            ),
        ],
      ),
    );
  }
}
