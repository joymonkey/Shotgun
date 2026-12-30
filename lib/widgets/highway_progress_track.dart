import 'dart:math' as math;
import 'dart:ui' show PathMetric;
import 'package:flutter/material.dart';
import '../l10n/l10n_ext.dart';
import '../theme/app_theme.dart';
import 'shotgun_logo.dart';

class VehicleOption {
  final String id;
  final String label;

  const VehicleOption({required this.id, required this.label});
}

class PaintColorOption {
  final String hex;
  final String label;
  final Color color;

  const PaintColorOption({
    required this.hex,
    required this.label,
    required this.color,
  });
}

const List<VehicleOption> vehicleOptions = [
  VehicleOption(id: 'sedan', label: 'Sedan'),
  VehicleOption(id: 'hatchback', label: 'Hatchback'),
  VehicleOption(id: 'suv', label: 'SUV'),
  VehicleOption(id: 'pickup', label: 'Pickup'),
  VehicleOption(id: 'minivan', label: 'Minivan'),
];

String localizedVehicleLabel(BuildContext context, String id) {
  final l10n = context.l10n;
  switch (id) {
    case 'sedan':
      return l10n.vehicleSedan;
    case 'hatchback':
      return l10n.vehicleHatchback;
    case 'suv':
      return l10n.vehicleSuv;
    case 'pickup':
      return l10n.vehiclePickup;
    case 'wagon':
      return l10n.vehicleWagon;
    case 'muscle':
      return l10n.vehicleCoupe;
    case 'minivan':
      return l10n.vehicleMinivan;
    default:
      return id;
  }
}

const List<PaintColorOption> paintColorOptions = [
  PaintColorOption(hex: '#1E8E5A', label: 'Interstate Green', color: Color(0xFF1E8E5A)),
  PaintColorOption(hex: '#3B82F6', label: 'Midnight Blue', color: Color(0xFF3B82F6)),
  PaintColorOption(hex: '#E03131', label: 'Rally Red', color: Color(0xFFE03131)),
  PaintColorOption(hex: '#F59E0B', label: 'Halogen Amber', color: Color(0xFFF59E0B)),
  PaintColorOption(hex: '#CBD5E1', label: 'Arctic Silver', color: Color(0xFFCBD5E1)),
  PaintColorOption(hex: '#EA580C', label: 'Sunset Copper', color: Color(0xFFEA580C)),
  PaintColorOption(hex: '#14B8A6', label: 'Coastal Teal', color: Color(0xFF14B8A6)),
];

Color parseVehicleColor(String hex) {
  final cleaned = hex.replaceAll('#', '').trim();
  if (cleaned.length == 6) {
    final value = int.tryParse('FF$cleaned', radix: 16);
    if (value != null) return Color(value);
  }
  return AppTheme.interstateGreen;
}

/// Crisp vector vehicle icon painted via CustomPainter (IP-safe, razor-sharp at any DPI).
class VectorVehicleIcon extends StatelessWidget {
  final String vehicleId;
  final Color paintColor;
  final double width;
  final double height;
  final bool showHeadlightGlow;
  final double headlightBoost;

  const VectorVehicleIcon({
    super.key,
    required this.vehicleId,
    required this.paintColor,
    this.width = 48,
    this.height = 24,
    this.showHeadlightGlow = false,
    this.headlightBoost = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _VehicleSilhouettePainter(
          vehicleId: vehicleId,
          paintColor: paintColor,
          showHeadlightGlow: showHeadlightGlow,
          headlightBoost: headlightBoost,
        ),
      ),
    );
  }
}

class _VehicleSilhouettePainter extends CustomPainter {
  final String vehicleId;
  final Color paintColor;
  final bool showHeadlightGlow;
  final double headlightBoost;

  _VehicleSilhouettePainter({
    required this.vehicleId,
    required this.paintColor,
    required this.showHeadlightGlow,
    this.headlightBoost = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Optional soft headlight beam cone extending slightly to the right
    if (showHeadlightGlow) {
      final boost = headlightBoost.clamp(0.0, 1.0);
      final beamReach = w * (1.24 + 0.28 * boost);
      final beamTop = h * (0.30 - 0.10 * boost);
      final beamBottom = h * (0.80 + 0.10 * boost);
      final beamPath = Path()
        ..moveTo(w * 0.94, h * 0.48)
        ..lineTo(beamReach, beamTop)
        ..lineTo(beamReach, beamBottom)
        ..lineTo(w * 0.94, h * 0.66)
        ..close();
      final beamPaint = Paint()
        ..shader = LinearGradient(
          colors: [
            Color.lerp(AppTheme.halogenAmber, const Color(0xFFFEF3C7), boost * 0.6)!
                .withValues(alpha: 0.42 + 0.48 * boost),
            AppTheme.halogenAmber.withValues(alpha: 0.0),
          ],
        ).createShader(
          Rect.fromLTWH(w * 0.94, beamTop, beamReach - w * 0.94, beamBottom - beamTop),
        );
      canvas.drawPath(beamPath, beamPaint);
    }

    final bodyPaint = Paint()
      ..color = paintColor
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final windowPaint = Paint()
      ..color = const Color(0xFF10151E)
      ..style = PaintingStyle.fill;

    final body = Path();
    final window = Path();

    switch (vehicleId) {
      case 'suv':
        body
          ..moveTo(w * 0.07, h * 0.76)
          ..lineTo(w * 0.07, h * 0.42)
          ..lineTo(w * 0.14, h * 0.16)
          ..lineTo(w * 0.62, h * 0.16)
          ..lineTo(w * 0.74, h * 0.40)
          ..lineTo(w * 0.94, h * 0.44)
          ..lineTo(w * 0.96, h * 0.74)
          ..lineTo(w * 0.07, h * 0.76)
          ..close();
        window
          ..moveTo(w * 0.17, h * 0.40)
          ..lineTo(w * 0.21, h * 0.22)
          ..lineTo(w * 0.59, h * 0.22)
          ..lineTo(w * 0.68, h * 0.40)
          ..close();
        break;

      case 'pickup':
        body
          ..moveTo(w * 0.05, h * 0.74)
          ..lineTo(w * 0.05, h * 0.44)
          ..lineTo(w * 0.40, h * 0.44)
          ..lineTo(w * 0.42, h * 0.16)
          ..lineTo(w * 0.66, h * 0.16)
          ..lineTo(w * 0.76, h * 0.42)
          ..lineTo(w * 0.95, h * 0.45)
          ..lineTo(w * 0.96, h * 0.74)
          ..close();
        window
          ..moveTo(w * 0.46, h * 0.40)
          ..lineTo(w * 0.47, h * 0.22)
          ..lineTo(w * 0.64, h * 0.22)
          ..lineTo(w * 0.71, h * 0.40)
          ..close();
        break;

      case 'hatchback':
        body
          ..moveTo(w * 0.08, h * 0.76)
          ..lineTo(w * 0.10, h * 0.44)
          ..lineTo(w * 0.22, h * 0.20)
          ..lineTo(w * 0.60, h * 0.20)
          ..lineTo(w * 0.74, h * 0.42)
          ..lineTo(w * 0.94, h * 0.48)
          ..lineTo(w * 0.95, h * 0.76)
          ..close();
        window
          ..moveTo(w * 0.20, h * 0.42)
          ..lineTo(w * 0.27, h * 0.26)
          ..lineTo(w * 0.57, h * 0.26)
          ..lineTo(w * 0.67, h * 0.42)
          ..close();
        break;

      case 'wagon':
        body
          ..moveTo(w * 0.06, h * 0.76)
          ..lineTo(w * 0.07, h * 0.44)
          ..lineTo(w * 0.12, h * 0.20)
          ..lineTo(w * 0.62, h * 0.20)
          ..lineTo(w * 0.74, h * 0.42)
          ..lineTo(w * 0.95, h * 0.46)
          ..lineTo(w * 0.96, h * 0.76)
          ..close();
        window
          ..moveTo(w * 0.14, h * 0.41)
          ..lineTo(w * 0.17, h * 0.25)
          ..lineTo(w * 0.59, h * 0.25)
          ..lineTo(w * 0.68, h * 0.41)
          ..close();
        break;

      case 'muscle':
        body
          ..moveTo(w * 0.06, h * 0.76)
          ..lineTo(w * 0.08, h * 0.46)
          ..lineTo(w * 0.26, h * 0.40)
          ..lineTo(w * 0.40, h * 0.24)
          ..lineTo(w * 0.64, h * 0.24)
          ..lineTo(w * 0.76, h * 0.42)
          ..lineTo(w * 0.96, h * 0.48)
          ..lineTo(w * 0.96, h * 0.76)
          ..close();
        window
          ..moveTo(w * 0.34, h * 0.42)
          ..lineTo(w * 0.43, h * 0.29)
          ..lineTo(w * 0.61, h * 0.29)
          ..lineTo(w * 0.70, h * 0.42)
          ..close();
        break;

      case 'minivan':
        body
          ..moveTo(w * 0.07, h * 0.76)
          ..lineTo(w * 0.08, h * 0.36)
          ..lineTo(w * 0.14, h * 0.16)
          ..lineTo(w * 0.68, h * 0.16)
          ..lineTo(w * 0.84, h * 0.42)
          ..lineTo(w * 0.95, h * 0.50)
          ..lineTo(w * 0.95, h * 0.76)
          ..close();
        window
          ..moveTo(w * 0.15, h * 0.40)
          ..lineTo(w * 0.19, h * 0.22)
          ..lineTo(w * 0.65, h * 0.22)
          ..lineTo(w * 0.77, h * 0.40)
          ..close();
        break;

      case 'sedan':
      default:
        body
          ..moveTo(w * 0.06, h * 0.76)
          ..lineTo(w * 0.08, h * 0.46)
          ..lineTo(w * 0.22, h * 0.42)
          ..lineTo(w * 0.32, h * 0.20)
          ..lineTo(w * 0.62, h * 0.20)
          ..lineTo(w * 0.74, h * 0.42)
          ..lineTo(w * 0.94, h * 0.47)
          ..lineTo(w * 0.95, h * 0.76)
          ..close();
        window
          ..moveTo(w * 0.28, h * 0.41)
          ..lineTo(w * 0.35, h * 0.25)
          ..lineTo(w * 0.59, h * 0.25)
          ..lineTo(w * 0.68, h * 0.41)
          ..close();
        break;
    }

    canvas.drawPath(body, bodyPaint);
    canvas.drawPath(body, outlinePaint);
    canvas.drawPath(window, windowPaint);

    // Subtle headlight & taillight dots
    if (headlightBoost > 0.01) {
      canvas.drawCircle(
        Offset(w * 0.92, h * 0.56),
        h * (0.11 + 0.06 * headlightBoost),
        Paint()
          ..color = const Color(0xFFFEF3C7)
              .withValues(alpha: 0.45 * headlightBoost),
      );
    }
    canvas.drawCircle(
      Offset(w * 0.92, h * 0.56),
      h * 0.055,
      Paint()
        ..color = Color.lerp(
          const Color(0xFFFDE68A),
          Colors.white,
          headlightBoost * 0.7,
        )!,
    );
    canvas.drawCircle(
      Offset(w * 0.09, h * 0.56),
      h * 0.05,
      Paint()..color = AppTheme.plateRed,
    );

    // Tires & alloy rims
    final tirePaint = Paint()..color = const Color(0xFF0D0F12);
    final rimPaint = Paint()..color = const Color(0xFFCBD5E1);
    final wheelRadius = h * 0.19;
    final wheelY = h * 0.78;
    for (final wheelX in [w * 0.25, w * 0.76]) {
      canvas.drawCircle(Offset(wheelX, wheelY), wheelRadius, tirePaint);
      canvas.drawCircle(Offset(wheelX, wheelY), wheelRadius * 0.46, rimPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _VehicleSilhouettePainter oldDelegate) {
    return oldDelegate.vehicleId != vehicleId ||
        oldDelegate.paintColor != paintColor ||
        oldDelegate.showHeadlightGlow != showHeadlightGlow ||
        oldDelegate.headlightBoost != headlightBoost;
  }
}

/// Interactive "Highway Lane" progress track where the learner's chosen vector
/// vehicle drives along a dashed-asphalt lane toward a green ROAD TEST sign.
class HighwayProgressTrack extends StatefulWidget {
  final double progress;
  final String vehicleId;
  final String vehicleColorHex;
  final bool isGoalComplete;
  final int arrivalTrigger;
  final VoidCallback? onCustomizeTap;

  const HighwayProgressTrack({
    super.key,
    required this.progress,
    required this.vehicleId,
    required this.vehicleColorHex,
    this.isGoalComplete = false,
    this.arrivalTrigger = 0,
    this.onCustomizeTap,
  });

  @override
  State<HighwayProgressTrack> createState() => _HighwayProgressTrackState();
}

class _HighwayProgressTrackState extends State<HighwayProgressTrack>
    with SingleTickerProviderStateMixin {
  late final AnimationController _arrivalController;

  @override
  void initState() {
    super.initState();
    _arrivalController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1650),
    );
  }

  @override
  void didUpdateWidget(covariant HighwayProgressTrack oldWidget) {
    super.didUpdateWidget(oldWidget);
    final triggered = widget.arrivalTrigger != oldWidget.arrivalTrigger &&
        widget.isGoalComplete;
    final justCompleted = !oldWidget.isGoalComplete && widget.isGoalComplete;
    if (triggered || justCompleted) {
      _arrivalController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _arrivalController.dispose();
    super.dispose();
  }

  double _headlightFlashBoost(double t) {
    if (t >= 0.12 && t <= 0.34) {
      return math.sin(((t - 0.12) / 0.22) * math.pi);
    }
    if (t >= 0.42 && t <= 0.64) {
      return math.sin(((t - 0.42) / 0.22) * math.pi);
    }
    return 0.0;
  }

  double _signGlowBoost(double t) {
    if (t < 0.25 || t > 1.0) return 0.0;
    return math.sin(((t - 0.25) / 0.75) * math.pi);
  }

  double? _signShimmerProgress(double t) {
    if (t < 0.30 || t > 0.90) return null;
    return ((t - 0.30) / 0.60).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final clamped = widget.progress.clamp(0.0, 1.0);
    final paintColor = parseVehicleColor(widget.vehicleColorHex);

    return GestureDetector(
      onTap: widget.onCustomizeTap,
      child: AnimatedBuilder(
        animation: _arrivalController,
        builder: (context, _) {
          final t = _arrivalController.value;
          final flashBoost =
              _arrivalController.isAnimating ? _headlightFlashBoost(t) : 0.0;
          final glowBoost =
              _arrivalController.isAnimating ? _signGlowBoost(t) : 0.0;
          final shimmer =
              _arrivalController.isAnimating ? _signShimmerProgress(t) : null;

          return Container(
            height: 74,
            decoration: BoxDecoration(
              color: const Color(0xFF151920),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.isGoalComplete
                    ? AppTheme.interstateGreenBright.withValues(
                        alpha: 0.45 + 0.35 * glowBoost,
                      )
                    : AppTheme.hairlineBorder,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const trackHeight = 74.0;
                  const vehicleWidth = 44.0;
                  const vehicleHeight = 22.0;
                  final trackSize = Size(constraints.maxWidth, trackHeight);
                  final path = _buildCurvedTrackPath(trackSize);
                  final metrics = path.computeMetrics().toList();
                  final PathMetric? metric =
                      metrics.isNotEmpty ? metrics.first : null;
                  final reduceMotion = MediaQuery.disableAnimationsOf(context);

                  return TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: clamped),
                    duration: reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, animatedProgress, _) {
                      double trailDist = 0.0;
                      Offset vehicleCenter = Offset(
                        constraints.maxWidth * 0.5,
                        trackHeight * 0.52,
                      );
                      double tiltAngle = 0.0;
                      const diamondSize = 34.0;
                      Offset diamondPos = Offset(23.0, trackHeight * 0.52);

                      if (metric != null && metric.length > 0) {
                        final startInset = math.min(82.0, metric.length * 0.28);
                        final endInset = math.min(40.0, metric.length * 0.22);
                        final usableLength =
                            (metric.length - startInset - endInset)
                                .clamp(0.0, metric.length);
                        final vehicleDist =
                            startInset + (usableLength * animatedProgress);
                        if (widget.isGoalComplete || animatedProgress >= 0.999) {
                          trailDist = metric.length;
                        } else if (animatedProgress <= 0.001) {
                          trailDist = 0.0;
                        } else {
                          trailDist = vehicleDist;
                        }

                        final tangent = metric.getTangentForOffset(vehicleDist);
                        if (tangent != null) {
                          vehicleCenter = tangent.position;
                          tiltAngle = (math.atan2(
                                    tangent.vector.dy,
                                    tangent.vector.dx,
                                  ) *
                                  0.45)
                              .clamp(-0.22, 0.22);
                        }

                        final diamondTangent = metric.getTangentForOffset(
                          math.min(44.0, metric.length * 0.14),
                        );
                        if (diamondTangent != null) {
                          diamondPos = diamondTangent.position;
                        }
                      }

                      final diamondLeft =
                          (diamondPos.dx - diamondSize / 2.0).clamp(4.0, 24.0);
                      final diamondTop = (diamondPos.dy - diamondSize / 2.0)
                          .clamp(4.0, trackHeight - diamondSize - 4.0);

                      return Stack(
                        children: [
                          // Curved S-road markings, MUTCD amber edge, and green trail
                          Positioned.fill(
                            child: CustomPaint(
                              painter: _HighwayRoadPainter(
                                path: path,
                                trailDistance: trailDist,
                              ),
                            ),
                          ),

                          // Left MUTCD yellow warning diamond start marker
                          Positioned(
                            left: diamondLeft,
                            top: diamondTop,
                            child: const MutcdDiamondGlyph(
                              size: diamondSize,
                              showSCurve: true,
                            ),
                          ),

                          // Miniature Interstate "ROAD TEST" finish sign
                          Positioned(
                            right: 8,
                            top: 14,
                            bottom: 14,
                            child: Container(
                              width: 42,
                              decoration: BoxDecoration(
                                color: AppTheme.interstateGreen,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: widget.isGoalComplete
                                      ? Color.lerp(
                                          Colors.white,
                                          AppTheme.interstateGreenBright,
                                          0.35,
                                        )!
                                      : Colors.white.withValues(alpha: 0.85),
                                  width: widget.isGoalComplete ? 1.4 : 1.1,
                                ),
                                boxShadow: widget.isGoalComplete
                                    ? [
                                        BoxShadow(
                                          color: AppTheme.interstateGreenBright
                                              .withValues(
                                            alpha: 0.30 + 0.45 * glowBoost,
                                          ),
                                          blurRadius: 8 + 8 * glowBoost,
                                          spreadRadius: 0.5 + 1.5 * glowBoost,
                                        ),
                                      ]
                                    : null,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(5),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          context.l10n.highwayRoadTop,
                                          style: const TextStyle(
                                            fontSize: 7.5,
                                            fontWeight: FontWeight.w800,
                                            color: Colors.white,
                                            letterSpacing: 0.5,
                                            height: 1.05,
                                          ),
                                        ),
                                        Text(
                                          context.l10n.highwayRoadBottom,
                                          style: const TextStyle(
                                            fontSize: 8,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white,
                                            letterSpacing: 0.5,
                                            height: 1.05,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (shimmer != null)
                                      Positioned.fill(
                                        child: CustomPaint(
                                          painter: _SignShimmerPainter(
                                            progress: shimmer,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Subtle completed checkmark badge on the ROAD TEST sign
                          if (widget.isGoalComplete)
                            Positioned(
                              right: 4,
                              top: 9,
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: AppTheme.interstateGreenBright,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppTheme.asphaltDeep,
                                    width: 1.5,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 9,
                                  color: AppTheme.asphaltDeep,
                                ),
                              ),
                            ),

                          // Vector vehicle tracking the S-curve tangent
                          Positioned(
                            left: vehicleCenter.dx - vehicleWidth / 2.0,
                            top: vehicleCenter.dy - vehicleHeight / 2.0 - 2.0,
                            child: Transform.rotate(
                              angle: tiltAngle,
                              child: VectorVehicleIcon(
                                vehicleId: widget.vehicleId,
                                paintColor: paintColor,
                                width: vehicleWidth,
                                height: vehicleHeight,
                                showHeadlightGlow: true,
                                headlightBoost: flashBoost,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SignShimmerPainter extends CustomPainter {
  final double progress;

  _SignShimmerPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = -size.width * 0.4 + (size.width * 1.8 * progress);
    final shimmerPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.0),
          Colors.white.withValues(alpha: 0.42),
          Colors.white.withValues(alpha: 0.0),
        ],
      ).createShader(
        Rect.fromLTWH(centerX - 12, 0, 24, size.height),
      );
    canvas.drawRect(Offset.zero & size, shimmerPaint);
  }

  @override
  bool shouldRepaint(covariant _SignShimmerPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

/// Builds the shared 180°-symmetric C1 cubic Bézier S-curve centerline so the
/// road painter and moving vehicle stay in exact geometric lockstep.
Path _buildCurvedTrackPath(Size size) {
  const startX = -20.0;
  final endX = (size.width - 36.0).clamp(startX + 1.0, size.width);
  final midX = (startX + endX) / 2.0;
  final spanX = endX - startX;
  final centerY = size.height * 0.52;
  const amp = 14.0;

  return Path()
    ..moveTo(startX, centerY + 8.0)
    ..cubicTo(
      startX + spanX * 0.16,
      centerY - amp * 1.45,
      midX - spanX * 0.14,
      centerY - amp * 0.85,
      midX,
      centerY,
    )
    ..cubicTo(
      midX + spanX * 0.14,
      centerY + amp * 0.85,
      endX - spanX * 0.16,
      centerY + amp * 1.45,
      endX,
      centerY - 8.0,
    );
}

class _HighwayRoadPainter extends CustomPainter {
  final Path path;
  final double trailDistance;

  _HighwayRoadPainter({
    required this.path,
    required this.trailDistance,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Subtle warm amber ambient wash tying into the warning-sign motif
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppTheme.halogenAmber.withValues(alpha: 0.08),
            AppTheme.halogenAmber.withValues(alpha: 0.04),
            AppTheme.interstateGreen.withValues(alpha: 0.05),
          ],
        ).createShader(Offset.zero & size),
    );

    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return;
    final metric = metrics.first;
    final clampedTrail = trailDistance.clamp(0.0, metric.length);
    final Path? trailPath =
        clampedTrail > 0.5 ? metric.extractPath(0.0, clampedTrail) : null;

    const roadWidth = 26.0;
    const borderWidth = roadWidth + 3.2;

    // 2. MUTCD Amber outer road border
    canvas.drawPath(
      path,
      Paint()
        ..color = AppTheme.halogenAmber.withValues(alpha: 0.58)
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // 3. Traveled shoulder highlight
    if (trailPath != null) {
      canvas.drawPath(
        trailPath,
        Paint()
          ..color = AppTheme.interstateGreenBright.withValues(alpha: 0.65)
          ..style = PaintingStyle.stroke
          ..strokeWidth = borderWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    // 4. Asphalt S-curve road body
    canvas.drawPath(
      path,
      Paint()
        ..color = AppTheme.asphaltDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = roadWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // 5. Interstate Green progress fill inside the road
    if (trailPath != null) {
      canvas.drawPath(
        trailPath,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              AppTheme.interstateGreen.withValues(alpha: 0.14),
              AppTheme.interstateGreen.withValues(alpha: 0.42),
            ],
          ).createShader(Offset.zero & size)
          ..style = PaintingStyle.stroke
          ..strokeWidth = roadWidth - 2.4
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    // 6. Crisp off-white flat-capped center dashes matching the logo
    const dashLen = 10.0;
    const dashGap = 9.0;
    final aheadDashPaint = Paint()
      ..color = AppTheme.textPrimary.withValues(alpha: 0.78)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.round;
    final traveledDashPaint = Paint()
      ..color = AppTheme.textPrimary.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.round;

    double d = 4.0;
    final limit = metric.length - 4.0;
    while (d < limit) {
      final end = math.min(d + dashLen, limit);
      if (end > d) {
        canvas.drawPath(
          metric.extractPath(d, end),
          d < clampedTrail ? traveledDashPaint : aheadDashPaint,
        );
      }
      d += dashLen + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant _HighwayRoadPainter oldDelegate) {
    return oldDelegate.trailDistance != trailDistance ||
        oldDelegate.path != path;
  }
}

/// Modal bottom sheet allowing the learner & supervisor to pick their
/// vehicle silhouette and paint color for the Highway Lane progress track.
Future<void> showVehicleGarageSheet({
  required BuildContext context,
  required String currentVehicleId,
  required String currentColorHex,
  required Future<void> Function(String vehicleId, String colorHex) onSave,
}) async {
  String selectedVehicle = vehicleOptions.any((o) => o.id == currentVehicleId)
      ? currentVehicleId
      : 'sedan';
  String selectedColor = currentColorHex;

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppTheme.cockpitSurface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (modalContext) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          final previewColor = parseVehicleColor(selectedColor);
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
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
                  const SizedBox(height: 14),
                  Text(
                    context.l10n.vehicleGarageTitle,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.vehicleGarageSubtitle,
                    style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  HighwayProgressTrack(
                    progress: 0.55,
                    vehicleId: selectedVehicle,
                    vehicleColorHex: selectedColor,
                  ),
                  const SizedBox(height: 18),
                  Text(context.l10n.onboardingVehicleStyle, style: AppTheme.sectionLabelStyle),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: vehicleOptions.map((opt) {
                      final isSelected = opt.id == selectedVehicle;
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () =>
                            setModalState(() => selectedVehicle = opt.id),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppTheme.interstateGreen.withValues(alpha: 0.2)
                                : AppTheme.cockpitElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? AppTheme.interstateGreenBright
                                  : AppTheme.hairlineBorder,
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              VectorVehicleIcon(
                                vehicleId: opt.id,
                                paintColor: previewColor,
                                width: 34,
                                height: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                localizedVehicleLabel(context, opt.id),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  Text(context.l10n.onboardingPaintColor, style: AppTheme.sectionLabelStyle),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: paintColorOptions.map((opt) {
                      final isSelected = opt.hex.toUpperCase() ==
                          selectedColor.toUpperCase();
                      return GestureDetector(
                        onTap: () =>
                            setModalState(() => selectedColor = opt.hex),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: opt.color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.white.withValues(alpha: 0.2),
                              width: isSelected ? 3 : 1,
                            ),
                          ),
                          child: isSelected
                              ? const Icon(Icons.check,
                                  size: 18, color: Colors.black87)
                              : null,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 22),
                  ElevatedButton(
                    onPressed: () async {
                      await onSave(selectedVehicle, selectedColor);
                      if (modalContext.mounted) Navigator.pop(modalContext);
                    },
                    child: Text(context.l10n.vehicleGarageSave),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
