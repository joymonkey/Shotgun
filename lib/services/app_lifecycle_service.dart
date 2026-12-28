import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Lightweight native lifecycle helper (Android moveTaskToBack on root Back)
/// with zero third-party plugin dependencies.
class AppLifecycleService {
  static const MethodChannel _channel =
      MethodChannel('com.joymonkey.shotgun/app_lifecycle');

  /// Moves the app task to the background on Android instead of destroying the
  /// host Activity / FlutterEngine. Returns `true` if handled natively.
  static Future<bool> moveToBackground() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return false;
    }
    try {
      final moved = await _channel.invokeMethod<bool>('moveToBackground');
      return moved ?? false;
    } catch (e) {
      // Safe no-op in unit tests or unsupported platforms
      debugPrint('AppLifecycleService unavailable: $e');
      return false;
    }
  }
}
