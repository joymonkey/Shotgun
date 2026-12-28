import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'shotgun_logo.dart';

/// Snappy ~0.9s "Click & Roll" intro animation played seamlessly on cold launch.
///
/// Sequence:
/// - 0.00–0.24: Top plunger clicks down and springs back
/// - 0.14–0.74: Clockwise highlight sweep across the 8 ticks while road dashes glide forward
/// - 0.76–1.00: Smooth opacity fade-out revealing the underlying screen
///
/// Supports tap-to-skip and honors [MediaQuery.disableAnimationsOf].
class ShotgunIntroSplash extends StatefulWidget {
  final VoidCallback onFinished;
  final Duration duration;

  const ShotgunIntroSplash({
    super.key,
    required this.onFinished,
    this.duration = const Duration(milliseconds: 900),
  });

  @override
  State<ShotgunIntroSplash> createState() => _ShotgunIntroSplashState();
}

class _ShotgunIntroSplashState extends State<ShotgunIntroSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _finishedNotified = false;
  bool _checkedReducedMotion = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _finish();
        }
      });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_checkedReducedMotion) return;
    _checkedReducedMotion = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _finish();
      });
    } else {
      _controller.forward();
    }
  }

  void _finish() {
    if (_finishedNotified) return;
    _finishedNotified = true;
    widget.onFinished();
  }

  void _skip() {
    _controller.stop();
    _finish();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _plungerValue(double t) {
    if (t <= 0.10) {
      return Curves.easeIn.transform((t / 0.10).clamp(0.0, 1.0));
    }
    if (t <= 0.24) {
      final p = ((t - 0.10) / 0.14).clamp(0.0, 1.0);
      return 1.0 - Curves.easeOutBack.transform(p);
    }
    return 0.0;
  }

  double _tickSweepValue(double t) {
    if (t < 0.14 || t > 0.74) return -1.0;
    final p = ((t - 0.14) / 0.60).clamp(0.0, 1.0);
    return Curves.easeOutCubic.transform(p);
  }

  double _roadScrollValue(double t) {
    if (t < 0.14) return 0.0;
    if (t > 0.74) return 1.0;
    final p = ((t - 0.14) / 0.60).clamp(0.0, 1.0);
    return Curves.easeInOut.transform(p);
  }

  double _opacityValue(double t) {
    if (t < 0.76) return 1.0;
    final p = ((t - 0.76) / 0.24).clamp(0.0, 1.0);
    return 1.0 - Curves.easeOut.transform(p);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _skip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value;
          return Opacity(
            opacity: _opacityValue(t).clamp(0.0, 1.0),
            child: ColoredBox(
              color: AppTheme.asphaltDeep,
              child: Center(
                child: ShotgunLogo(
                  size: 168,
                  detail: ShotgunLogoDetail.detailed,
                  plungerPress: _plungerValue(t),
                  tickSweep: _tickSweepValue(t),
                  roadScroll: _roadScrollValue(t),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
