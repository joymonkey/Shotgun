import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Lightweight native wake-lock toggle (Android FLAG_KEEP_SCREEN_ON & iOS isIdleTimerDisabled)
/// with zero third-party plugin dependencies.
class ScreenWakelockService {
  static const MethodChannel _channel =
      MethodChannel('com.joymonkey.shotgun/wakelock');

  static Future<void> setEnabled(bool enabled) async {
    try {
      await _channel.invokeMethod<void>('setEnabled', {'enabled': enabled});
    } catch (e) {
      // Safe no-op in unit tests or unsupported platforms
      debugPrint('ScreenWakelockService unavailable: $e');
    }
  }
}
