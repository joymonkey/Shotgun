import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';

import '../config/app_config.dart';
import '../theme/app_theme.dart';

/// Controls tick/stroke weight adaptation for small icon sizes and monochrome.
enum ShotgunLogoDetail { auto, detailed, compact }

/// Single-source-of-truth flat-vector renderer for the Shotgun Learner Log mark.
///
/// Exact v3 geometry:
/// - Flat white stopwatch bezel with 3 top pushers and Interstate Green rim/stems
/// - 8 non-cardinal dial ticks (1, 2, 4, 5, 7, 8, 10, 11 o'clock)
/// - Enlarged MUTCD yellow diamond with dark inner hairline border
/// - Exact 180°-symmetric constant-width S-curve highway with 6 equal dashes
class ShotgunLogoPainter extends CustomPainter {
  /// Normalized coordinate space constants (1024x1024).
  static const double _normCx = 512.0;
  static const double _normCy = 560.0;
  static const double _normOx = 512.0;
  static const double _normOy = 514.0;
  static const double _baseSpan = 740.0;

  static const double _bezelRadius = 286.0;
  static const double _greenRimRadius = 248.0;
  static const double _dialRadius = 224.0;
  static const double _monoDialRadius = 232.0;

  static const double _diamondOuter = 304.0;
  static const double _diamondOuterRx = 28.0;
  static const double _diamondInnerBorder = 268.0;
  static const double _diamondInnerRx = 19.0;
  static const double _diamondClipSize = 258.0;
  static const double _diamondClipRx = 15.0;
  static const double _dashClipSize = 242.0;
  static const double _dashClipRx = 13.0;

  static const double _roadWidth = 74.0; // half_w = 37.0 (constant 180° symmetry)
  static const double _dashWidth = 9.0;
  static const double _dashLenFraction = 0.08;
  static const double _dashPeriodFraction = 0.14;
  static const List<double> _dashStartFractions = [
    0.11,
    0.25,
    0.39,
    0.53,
    0.67,
    0.81,
  ];

  /// 8 non-cardinal hour ticks in degrees clockwise from 12 o'clock.
  static const List<double> _nonCardinalDegrees = [
    30.0,
    60.0,
    120.0,
    150.0,
    210.0,
    240.0,
    300.0,
    330.0,
  ];

  final bool monochrome;
  final Color monochromeColor;
  final bool showBackground;
  final Color backgroundColor;
  final double backgroundCornerRadiusFraction;
  final double contentScale;
  final ShotgunLogoDetail detail;

  /// Animation driver: 0.0 resting, 1.0 top center plunger pressed down.
  final double plungerPress;

  /// Animation driver: < 0.0 idle resting state, 0.0..1.0 clockwise tick sweep.
  final double tickSweep;

  /// Animation driver: 0.0..1.0 scrolls center dashes forward along the S-curve.
  final double roadScroll;

  const ShotgunLogoPainter({
    this.monochrome = false,
    this.monochromeColor = const Color(0xFFFFFFFF),
    this.showBackground = false,
    this.backgroundColor = AppTheme.asphaltDeep,
    this.backgroundCornerRadiusFraction = 0.226,
    this.contentScale = 1.0,
    this.detail = ShotgunLogoDetail.auto,
    this.plungerPress = 0.0,
    this.tickSweep = -1.0,
    this.roadScroll = 0.0,
  });

  bool _useCompact(double minDim) {
    switch (detail) {
      case ShotgunLogoDetail.compact:
        return true;
      case ShotgunLogoDetail.detailed:
        return false;
      case ShotgunLogoDetail.auto:
        return monochrome || minDim < 44.0;
    }
  }

  /// Builds the exact two-segment C1-continuous cubic Bézier S-curve centerline.
  static Path buildSCurveCenterline() {
    final path = Path();
    path.moveTo(_normCx - 42.0, _normCy + 168.0);
    path.cubicTo(
      _normCx + 88.0,
      _normCy + 114.0,
      _normCx + 80.0,
      _normCy + 32.0,
      _normCx,
      _normCy,
    );
    path.cubicTo(
      _normCx - 80.0,
      _normCy - 32.0,
      _normCx - 88.0,
      _normCy - 114.0,
      _normCx + 42.0,
      _normCy - 168.0,
    );
    return path;
  }

  RRect _centeredDiamondRRect(double side, double radius) {
    final half = side / 2.0;
    return RRect.fromRectAndRadius(
      Rect.fromLTRB(_normCx - half, _normCy - half, _normCx + half, _normCy + half),
      Radius.circular(radius),
    );
  }

  void _withDiamondRotation(Canvas canvas, VoidCallback draw) {
    canvas.save();
    canvas.translate(_normCx, _normCy);
    canvas.rotate(math.pi / 4.0);
    canvas.translate(-_normCx, -_normCy);
    draw();
    canvas.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final minDim = math.min(size.width, size.height);
    if (minDim <= 0) return;

    if (showBackground) {
      final bgRect = Offset.zero & size;
      final bgRRect = RRect.fromRectAndRadius(
        bgRect,
        Radius.circular(minDim * backgroundCornerRadiusFraction),
      );
      canvas.drawRRect(bgRRect, Paint()..color = backgroundColor);
    }

    final compact = _useCompact(minDim);
    final unitScale = (minDim / _baseSpan) * contentScale;

    canvas.save();
    canvas.translate(size.width / 2.0, size.height / 2.0);
    canvas.scale(unitScale, unitScale);
    canvas.translate(-_normOx, -_normOy);

    if (monochrome) {
      // Save layer in normalized canvas bounds so BlendMode.clear carves true
      // transparent alpha cutouts (required for Android 13+ themed icons).
      canvas.saveLayer(
        const Rect.fromLTRB(0, 0, 1024, 1024),
        Paint(),
      );
      _paintMonochrome(canvas, compact: compact);
      canvas.restore();
    } else {
      _paintColor(canvas, compact: compact);
    }

    canvas.restore();
  }

  void _paintPushers(
    Canvas canvas, {
    required Paint stemPaint,
    required Paint capPaint,
  }) {
    final pressOffset = plungerPress.clamp(-0.35, 1.0) * 22.0;

    // Center crown (0°) — animated downward when plungerPress != 0
    final stemTop = (_normCy - _bezelRadius - 52.0) + pressOffset;
    const stemBottom = _normCy - _bezelRadius + 18.0;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(_normCx - 29.0, stemTop, _normCx + 29.0, stemBottom),
        const Radius.circular(5.0),
      ),
      stemPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          _normCx - 64.0,
          (_normCy - _bezelRadius - 106.0) + pressOffset,
          128.0,
          62.0,
        ),
        const Radius.circular(18.0),
      ),
      capPaint,
    );

    // Two symmetric angled side pushers (-42° and +42°)
    for (final deg in const [-42.0, 42.0]) {
      canvas.save();
      canvas.translate(_normCx, _normCy);
      canvas.rotate(deg * math.pi / 180.0);
      canvas.translate(-_normCx, -_normCy);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(_normCx - 23.0, _normCy - _bezelRadius - 44.0, 46.0, 62.0),
          const Radius.circular(5.0),
        ),
        stemPaint,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(_normCx - 47.0, _normCy - _bezelRadius - 88.0, 94.0, 52.0),
          const Radius.circular(15.0),
        ),
        capPaint,
      );
      canvas.restore();
    }
  }

  void _paintTicks(
    Canvas canvas, {
    required bool compact,
    required Color baseColor,
    bool allowSweepHighlight = false,
  }) {
    const rIn = 186.0;
    final rOut = compact ? 214.0 : 212.0;
    final strokeW = compact ? 15.5 : 13.0;

    for (var i = 0; i < _nonCardinalDegrees.length; i++) {
      final deg = _nonCardinalDegrees[i];
      var color = baseColor;
      if (allowSweepHighlight && tickSweep >= 0.0 && tickSweep <= 1.0) {
        final tickPos = i / (_nonCardinalDegrees.length - 1);
        final dist = (tickSweep - tickPos).abs();
        if (dist < 0.22) {
          final intensity = 1.0 - (dist / 0.22);
          color = Color.lerp(
            baseColor,
            AppTheme.interstateGreenBright,
            intensity,
          )!;
        }
      }

      final rad = (deg - 90.0) * math.pi / 180.0;
      final p1 = Offset(
        _normCx + rIn * math.cos(rad),
        _normCy + rIn * math.sin(rad),
      );
      final p2 = Offset(
        _normCx + rOut * math.cos(rad),
        _normCy + rOut * math.sin(rad),
      );
      canvas.drawLine(
        p1,
        p2,
        Paint()
          ..color = color
          ..strokeWidth = strokeW
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke,
      );
    }
  }

  Path _rotatedDiamondPath(double side, double radius) {
    final base = Path()..addRRect(_centeredDiamondRRect(side, radius));
    final matrix = Matrix4.identity()
      ..translateByDouble(_normCx, _normCy, 0.0, 1.0)
      ..rotateZ(math.pi / 4.0)
      ..translateByDouble(-_normCx, -_normCy, 0.0, 1.0);
    return base.transform(matrix.storage);
  }

  void _paintSCurveRoadAndDashes(
    Canvas canvas, {
    required Paint roadPaint,
    required Paint dashPaint,
  }) {
    final centerline = buildSCurveCenterline();

    // Asphalt S-curve clipped inside the inner diamond border
    canvas.save();
    canvas.clipPath(_rotatedDiamondPath(_diamondClipSize, _diamondClipRx));
    canvas.drawPath(centerline, roadPaint);
    canvas.restore();

    // 6 equal-width, equal-length center dashes clipped inside inset diamond
    final metrics = centerline.computeMetrics().toList();
    if (metrics.isEmpty) return;
    final PathMetric metric = metrics.first;
    final totalLen = metric.length;
    final phaseShift = (roadScroll % 1.0) * _dashPeriodFraction;

    canvas.save();
    canvas.clipPath(_rotatedDiamondPath(_dashClipSize, _dashClipRx));

    // Include one extra leading dash when scrolling so dashes enter smoothly
    final starts = phaseShift > 0.0001
        ? <double>[_dashStartFractions.first - _dashPeriodFraction, ..._dashStartFractions]
        : _dashStartFractions;

    for (final baseStart in starts) {
      final s0 = baseStart + phaseShift;
      final s1 = s0 + _dashLenFraction;
      final startDist = (s0 * totalLen).clamp(0.0, totalLen);
      final endDist = (s1 * totalLen).clamp(0.0, totalLen);
      if (endDist <= startDist) continue;
      final segment = metric.extractPath(startDist, endDist);
      canvas.drawPath(segment, dashPaint);
    }
    canvas.restore();
  }

  void _paintColor(Canvas canvas, {required bool compact}) {
    final whitePaint = Paint()..color = AppTheme.textPrimary;
    final greenPaint = Paint()..color = AppTheme.interstateGreen;
    final darkPaint = Paint()..color = AppTheme.asphaltDeep;
    final amberPaint = Paint()..color = AppTheme.halogenAmber;

    _paintPushers(canvas, stemPaint: greenPaint, capPaint: whitePaint);

    // Outer bezel, green rim, dark dial face
    canvas.drawCircle(const Offset(_normCx, _normCy), _bezelRadius, whitePaint);
    canvas.drawCircle(const Offset(_normCx, _normCy), _greenRimRadius, greenPaint);
    canvas.drawCircle(const Offset(_normCx, _normCy), _dialRadius, darkPaint);

    // 8 non-cardinal ticks
    _paintTicks(
      canvas,
      compact: compact,
      baseColor: AppTheme.textPrimary,
      allowSweepHighlight: true,
    );

    // Enlarged MUTCD yellow diamond + dark inset hairline border
    _withDiamondRotation(canvas, () {
      canvas.drawRRect(
        _centeredDiamondRRect(_diamondOuter, _diamondOuterRx),
        amberPaint,
      );
      canvas.drawRRect(
        _centeredDiamondRRect(_diamondInnerBorder, _diamondInnerRx),
        Paint()
          ..color = AppTheme.asphaltDeep
          ..style = PaintingStyle.stroke
          ..strokeWidth = 9.5,
      );
    });

    // Constant-width symmetric S-curve highway with 6 equal white center dashes
    _paintSCurveRoadAndDashes(
      canvas,
      roadPaint: Paint()
        ..color = AppTheme.asphaltDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = _roadWidth
        ..strokeCap = StrokeCap.butt
        ..strokeJoin = StrokeJoin.round,
      dashPaint: Paint()
        ..color = AppTheme.textPrimary
        ..style = PaintingStyle.stroke
        ..strokeWidth = _dashWidth
        ..strokeCap = StrokeCap.butt
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _paintMonochrome(Canvas canvas, {required bool compact}) {
    final solidPaint = Paint()..color = monochromeColor;
    final clearPaint = Paint()..blendMode = BlendMode.clear;

    _paintPushers(canvas, stemPaint: solidPaint, capPaint: solidPaint);

    // Single outer ring with true transparent dial cutout
    canvas.drawCircle(const Offset(_normCx, _normCy), _bezelRadius, solidPaint);
    canvas.drawCircle(const Offset(_normCx, _normCy), _monoDialRadius, clearPaint);

    // 8 bold non-cardinal ticks
    _paintTicks(canvas, compact: compact, baseColor: monochromeColor);

    // Solid diamond with clear inset border cutout
    _withDiamondRotation(canvas, () {
      canvas.drawRRect(
        _centeredDiamondRRect(_diamondOuter, _diamondOuterRx),
        solidPaint,
      );
      canvas.drawRRect(
        _centeredDiamondRRect(_diamondInnerBorder, _diamondInnerRx),
        Paint()
          ..blendMode = BlendMode.clear
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10.0,
      );
    });

    // Clear S-curve road cutout + solid dashes restored inside road
    _paintSCurveRoadAndDashes(
      canvas,
      roadPaint: Paint()
        ..blendMode = BlendMode.clear
        ..style = PaintingStyle.stroke
        ..strokeWidth = _roadWidth
        ..strokeCap = StrokeCap.butt
        ..strokeJoin = StrokeJoin.round,
      dashPaint: Paint()
        ..color = monochromeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = _dashWidth
        ..strokeCap = StrokeCap.butt
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant ShotgunLogoPainter oldDelegate) {
    return oldDelegate.monochrome != monochrome ||
        oldDelegate.monochromeColor != monochromeColor ||
        oldDelegate.showBackground != showBackground ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.backgroundCornerRadiusFraction != backgroundCornerRadiusFraction ||
        oldDelegate.contentScale != contentScale ||
        oldDelegate.detail != detail ||
        oldDelegate.plungerPress != plungerPress ||
        oldDelegate.tickSweep != tickSweep ||
        oldDelegate.roadScroll != roadScroll;
  }
}

/// Drop-in flat-vector logo widget sized cleanly for AppBars, onboarding, and About.
class ShotgunLogo extends StatelessWidget {
  final double size;
  final bool monochrome;
  final Color monochromeColor;
  final bool showBackground;
  final Color backgroundColor;
  final double contentScale;
  final ShotgunLogoDetail detail;
  final double plungerPress;
  final double tickSweep;
  final double roadScroll;

  const ShotgunLogo({
    super.key,
    this.size = 32,
    this.monochrome = false,
    this.monochromeColor = const Color(0xFFFFFFFF),
    this.showBackground = false,
    this.backgroundColor = AppTheme.asphaltDeep,
    this.contentScale = 1.0,
    this.detail = ShotgunLogoDetail.auto,
    this.plungerPress = 0.0,
    this.tickSweep = -1.0,
    this.roadScroll = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: ShotgunLogoPainter(
            monochrome: monochrome,
            monochromeColor: monochromeColor,
            showBackground: showBackground,
            backgroundColor: backgroundColor,
            contentScale: contentScale,
            detail: detail,
            plungerPress: plungerPress,
            tickSweep: tickSweep,
            roadScroll: roadScroll,
          ),
        ),
      ),
    );
  }
}

/// Stacked logo + dynamic wordmark driven strictly from [AppConfig].
class ShotgunLogoLockup extends StatelessWidget {
  final double iconSize;

  const ShotgunLogoLockup({
    super.key,
    this.iconSize = 78,
  });

  String _subtitleFromConfig() {
    final shortName = AppConfig.shortName.trim();
    final fullName = AppConfig.fullName.trim();
    if (fullName.toLowerCase().startsWith(shortName.toLowerCase())) {
      final remainder = fullName.substring(shortName.length).trim();
      if (remainder.isNotEmpty) return remainder.toUpperCase();
    }
    return fullName.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final shortTitle = AppConfig.shortName.toUpperCase();
    final subtitle = _subtitleFromConfig();
    final showSubtitle = subtitle.isNotEmpty && subtitle != shortTitle;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ShotgunLogo(size: iconSize),
        const SizedBox(height: 10),
        Text(
          shortTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.8,
            color: AppTheme.textPrimary,
            height: 1.05,
          ),
        ),
        if (showSubtitle) ...[
          const SizedBox(height: 3),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.2,
              color: AppTheme.halogenAmber,
            ),
          ),
        ],
      ],
    );
  }
}

/// Compact flat-vector MUTCD yellow warning diamond micro-glyph matching the
/// inner sign of [ShotgunLogoPainter].
class MutcdDiamondGlyph extends StatelessWidget {
  final double size;
  final bool showSCurve;

  const MutcdDiamondGlyph({
    super.key,
    this.size = 16.0,
    this.showSCurve = true,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _MutcdDiamondPainter(showSCurve: showSCurve),
        ),
      ),
    );
  }
}

class _MutcdDiamondPainter extends CustomPainter {
  final bool showSCurve;

  const _MutcdDiamondPainter({required this.showSCurve});

  @override
  void paint(Canvas canvas, Size size) {
    final minDim = math.min(size.width, size.height);
    if (minDim <= 0) return;

    final cx = size.width / 2.0;
    final cy = size.height / 2.0;
    final outerSide = minDim * 0.68;
    final outerRadius = outerSide * 0.095;
    final innerSide = outerSide * 0.82;
    final innerRadius = innerSide * 0.075;
    final borderWidth = (minDim * 0.065).clamp(1.0, 2.2);

    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(math.pi / 4.0);
    canvas.translate(-cx, -cy);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, cy),
          width: outerSide,
          height: outerSide,
        ),
        Radius.circular(outerRadius),
      ),
      Paint()..color = AppTheme.halogenAmber,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, cy),
          width: innerSide,
          height: innerSide,
        ),
        Radius.circular(innerRadius),
      ),
      Paint()
        ..color = AppTheme.asphaltDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth,
    );
    canvas.restore();

    if (!showSCurve) return;

    final clipSide = outerSide * 0.74;
    final clipRadius = innerRadius * 0.85;
    final clipBase = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx, cy),
            width: clipSide,
            height: clipSide,
          ),
          Radius.circular(clipRadius),
        ),
      );
    final matrix = Matrix4.identity()
      ..translateByDouble(cx, cy, 0.0, 1.0)
      ..rotateZ(math.pi / 4.0)
      ..translateByDouble(-cx, -cy, 0.0, 1.0);
    final clipPath = clipBase.transform(matrix.storage);

    final scale = outerSide / 304.0;
    final centerline = Path()
      ..moveTo(cx - 42.0 * scale, cy + 168.0 * scale)
      ..cubicTo(
        cx + 88.0 * scale,
        cy + 114.0 * scale,
        cx + 80.0 * scale,
        cy + 32.0 * scale,
        cx,
        cy,
      )
      ..cubicTo(
        cx - 80.0 * scale,
        cy - 32.0 * scale,
        cx - 88.0 * scale,
        cy - 114.0 * scale,
        cx + 42.0 * scale,
        cy - 168.0 * scale,
      );

    canvas.save();
    canvas.clipPath(clipPath);
    canvas.drawPath(
      centerline,
      Paint()
        ..color = AppTheme.asphaltDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = (outerSide * 0.23).clamp(1.6, 5.0)
        ..strokeCap = StrokeCap.butt
        ..strokeJoin = StrokeJoin.round,
    );

    if (minDim >= 22.0) {
      final metrics = centerline.computeMetrics().toList();
      if (metrics.isNotEmpty) {
        final metric = metrics.first;
        final totalLen = metric.length;
        final dashPaint = Paint()
          ..color = AppTheme.textPrimary
          ..style = PaintingStyle.stroke
          ..strokeWidth = (outerSide * 0.045).clamp(0.8, 1.4)
          ..strokeCap = StrokeCap.butt
          ..strokeJoin = StrokeJoin.round;

        const dashLenFrac = 0.11;
        const starts = [0.16, 0.36, 0.56, 0.76];
        for (final s0 in starts) {
          final startDist = (s0 * totalLen).clamp(0.0, totalLen);
          final endDist = ((s0 + dashLenFrac) * totalLen).clamp(0.0, totalLen);
          if (endDist > startDist) {
            canvas.drawPath(metric.extractPath(startDist, endDist), dashPaint);
          }
        }
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MutcdDiamondPainter oldDelegate) {
    return oldDelegate.showSCurve != showSCurve;
  }
}

/// Animated [ShotgunLogo] whose S-curve center dashes scroll gently while
/// [isActive] is true, freezing smoothly when paused and honoring reduced motion.
class ScrollingShotgunLogo extends StatefulWidget {
  final bool isActive;
  final double size;
  final ShotgunLogoDetail detail;
  final Duration period;

  const ScrollingShotgunLogo({
    super.key,
    required this.isActive,
    this.size = 24.0,
    this.detail = ShotgunLogoDetail.compact,
    this.period = const Duration(milliseconds: 1800),
  });

  @override
  State<ScrollingShotgunLogo> createState() => _ScrollingShotgunLogoState();
}

class _ScrollingShotgunLogoState extends State<ScrollingShotgunLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.period);
  }

  void _syncAnimation() {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (widget.isActive && !reduceMotion) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else if (_controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant ScrollingShotgunLogo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.period != widget.period) {
      _controller.duration = widget.period;
    }
    _syncAnimation();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return ShotgunLogo(
          size: widget.size,
          detail: widget.detail,
          roadScroll: _controller.value,
        );
      },
    );
  }
}

/// Crisp line-art stopwatch with a centered `+` symbol, shared by the
/// Dashboard "Add Drive" button and Logbook AppBar add action.
class StopwatchAddIcon extends StatelessWidget {
  final double size;
  final Color? color;

  const StopwatchAddIcon({
    super.key,
    this.size = 22.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor =
        color ?? IconTheme.of(context).color ?? AppTheme.textPrimary;
    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _StopwatchAddIconPainter(color: effectiveColor),
        ),
      ),
    );
  }
}

class _StopwatchAddIconPainter extends CustomPainter {
  final Color color;

  const _StopwatchAddIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    if (s <= 0) return;

    final strokeWidth = (s * 0.085).clamp(1.5, 2.4);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2.0;
    final cy = size.height * 0.57;
    final r = s * 0.35;

    // Dial circle
    canvas.drawCircle(Offset(cx, cy), r, paint);

    // Top crown cap + stem
    final crownY = cy - r - s * 0.12;
    canvas.drawLine(
      Offset(cx - s * 0.13, crownY),
      Offset(cx + s * 0.13, crownY),
      paint,
    );
    canvas.drawLine(Offset(cx, crownY), Offset(cx, cy - r), paint);

    // Angled upper-right side pusher (-45°)
    const sideAngle = -math.pi / 4.0;
    final sideCos = math.cos(sideAngle);
    final sideSin = math.sin(sideAngle);
    final sideStart = Offset(cx + r * sideCos, cy + r * sideSin);
    final sideEnd = Offset(
      cx + (r + s * 0.11) * sideCos,
      cy + (r + s * 0.11) * sideSin,
    );
    canvas.drawLine(sideStart, sideEnd, paint);

    // Centered '+' inside the dial
    final arm = r * 0.44;
    canvas.drawLine(Offset(cx - arm, cy), Offset(cx + arm, cy), paint);
    canvas.drawLine(Offset(cx, cy - arm), Offset(cx, cy + arm), paint);
  }

  @override
  bool shouldRepaint(covariant _StopwatchAddIconPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
