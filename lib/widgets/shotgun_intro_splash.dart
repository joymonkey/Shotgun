import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'shotgun_logo.dart';

/// Snappy ~1.35s "Click & Roll" intro animation played seamlessly on cold launch.
///
/// Sequence (after [isReady] is true and the underlying screen has settled):
/// - 0.00–0.08: Brief resting beat so the eye locks on after native splash handoff
/// - 0.08–0.30: Top plunger clicks down and springs back
/// - 0.22–0.78: Clockwise highlight sweep across the 8 ticks while road dashes glide forward (2 full periods)
/// - 0.80–1.00: Smooth opacity fade-out revealing the underlying screen
///
/// Holds steady on the dark splash logo while [isReady] is false, supports
/// tap-to-skip once ready, and honors [MediaQuery.disableAnimationsOf].
class ShotgunIntroSplash extends StatefulWidget {
  final VoidCallback onFinished;
  final Duration duration;
  final bool isReady;

  const ShotgunIntroSplash({
    super.key,
    required this.onFinished,
    this.duration = const Duration(milliseconds: 1350),
    this.isReady = true,
  });

  @override
  State<ShotgunIntroSplash> createState() => _ShotgunIntroSplashState();
}

class _ShotgunIntroSplashState extends State<ShotgunIntroSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _finishedNotified = false;
  bool _startScheduled = false;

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

  void _scheduleStartIfReady() {
    if (!widget.isReady || _startScheduled || _finishedNotified) return;
    _startScheduled = true;

    // Wait for the current frame (which mounts/lays out the underlying screen)
    // plus one clean settled frame before starting the animation clock so
    // cold-start layout/shader work never eats the intro animation.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _finishedNotified) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _finish();
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_finishedNotified) {
          _controller.forward();
        }
      });
      WidgetsBinding.instance.scheduleFrame();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scheduleStartIfReady();
  }

  @override
  void didUpdateWidget(covariant ShotgunIntroSplash oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (widget.isReady) {
      _scheduleStartIfReady();
    }
  }

  void _finish() {
    if (_finishedNotified) return;
    _finishedNotified = true;
    widget.onFinished();
  }

  void _skip() {
    if (!widget.isReady) return;
    _controller.stop();
    _finish();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _plungerValue(double t) {
    if (t < 0.08) return 0.0;
    if (t <= 0.17) {
      return Curves.easeIn.transform(((t - 0.08) / 0.09).clamp(0.0, 1.0));
    }
    if (t <= 0.30) {
      final p = ((t - 0.17) / 0.13).clamp(0.0, 1.0);
      return 1.0 - Curves.easeOutBack.transform(p);
    }
    return 0.0;
  }

  double _tickSweepValue(double t) {
    if (t < 0.22 || t > 0.78) return -1.0;
    final p = ((t - 0.22) / 0.56).clamp(0.0, 1.0);
    return Curves.easeOutCubic.transform(p);
  }

  double _roadScrollValue(double t) {
    if (t < 0.22) return 0.0;
    if (t > 0.78) return 2.0;
    final p = ((t - 0.22) / 0.56).clamp(0.0, 1.0);
    return Curves.easeInOut.transform(p) * 2.0;
  }

  double _opacityValue(double t) {
    if (t < 0.80) return 1.0;
    final p = ((t - 0.80) / 0.20).clamp(0.0, 1.0);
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
