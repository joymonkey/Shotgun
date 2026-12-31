import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Lightweight native Android notification bridge for showing a live-ticking
/// chronometer in the status bar and lock screen when the user leaves the app
/// during an active drive. Zero third-party plugin dependencies.
class ActiveDriveNotificationService {
  static const MethodChannel _channel =
      MethodChannel('com.joymonkey.shotgun/active_drive_notification');
  static const String _kPermissionPrompted =
      'active_drive_notif_permission_prompted';

  static int _visibleSessionScreens = 0;
  static String? _lastSyncedSignature;
  static bool _permissionRequestInFlight = false;

  /// True when either `ActiveDriveScreen` or `DriveSummaryScreen` is mounted,
  /// preventing duplicate navigation when tapping the notification.
  static bool get isSessionScreenVisible => _visibleSessionScreens > 0;

  static void markSessionScreenVisible() {
    _visibleSessionScreens++;
  }

  static void markSessionScreenHidden() {
    if (_visibleSessionScreens > 0) {
      _visibleSessionScreens--;
    }
  }

  /// Syncs active drive state and localized copy to Android.
  ///
  /// Deduplicates identical states synchronously so per-second UI timer ticks
  /// do not send redundant platform channel calls while a drive is running.
  static Future<void> syncState({
    required bool isTracking,
    required bool isPaused,
    required int? effectiveStartEpochMs,
    required String channelName,
    required String channelDescription,
    required String runningTitle,
    required String runningBody,
    required String pausedTitle,
    required String pausedBody,
  }) async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    final signature = !isTracking
        ? 'idle'
        : isPaused
            ? 'paused|$channelName|$channelDescription|$pausedTitle|$pausedBody'
            : 'running|$effectiveStartEpochMs|$channelName|$channelDescription|$runningTitle|$runningBody';

    if (signature == _lastSyncedSignature) {
      return;
    }
    _lastSyncedSignature = signature;

    try {
      await _channel.invokeMethod<void>('syncState', {
        'isTracking': isTracking,
        'isPaused': isPaused,
        'effectiveStartEpochMs': effectiveStartEpochMs,
        'channelName': channelName,
        'channelDescription': channelDescription,
        'runningTitle': runningTitle,
        'runningBody': runningBody,
        'pausedTitle': pausedTitle,
        'pausedBody': pausedBody,
      });
    } catch (e) {
      // Safe no-op in unit tests or unsupported platforms.
      _lastSyncedSignature = null;
      debugPrint('ActiveDriveNotificationService syncState unavailable: $e');
    }
  }

  /// Prompts for Android 13+ `POST_NOTIFICATIONS` permission at most once per
  /// install, contextually when the user starts their first active drive.
  static Future<bool> requestPermissionOnceIfNeeded() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return false;
    }
    if (_permissionRequestInFlight) {
      return false;
    }

    _permissionRequestInFlight = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_kPermissionPrompted) == true) {
        return false;
      }
      await prefs.setBool(_kPermissionPrompted, true);
      final granted =
          await _channel.invokeMethod<bool>('requestPermissionIfNeeded');
      return granted ?? false;
    } catch (e) {
      debugPrint(
        'ActiveDriveNotificationService requestPermission unavailable: $e',
      );
      return false;
    } finally {
      _permissionRequestInFlight = false;
    }
  }

  /// Returns `true` once if the app was launched by tapping the active drive
  /// notification.
  static Future<bool> consumePendingOpenActiveDrive() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return false;
    }
    try {
      final shouldOpen =
          await _channel.invokeMethod<bool>('consumePendingOpenActiveDrive');
      return shouldOpen ?? false;
    } catch (e) {
      debugPrint(
        'ActiveDriveNotificationService consumePendingOpenActiveDrive unavailable: $e',
      );
      return false;
    }
  }

  /// Registers a callback for warm-start notification taps (`onNewIntent`).
  static void setOnNotificationTap(VoidCallback? handler) {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    if (handler == null) {
      _channel.setMethodCallHandler(null);
      return;
    }
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'openActiveDrive') {
        handler();
      }
    });
  }

  @visibleForTesting
  static void resetForTesting() {
    _visibleSessionScreens = 0;
    _lastSyncedSignature = null;
    _permissionRequestInFlight = false;
    _channel.setMethodCallHandler(null);
  }
}
