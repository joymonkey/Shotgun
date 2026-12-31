import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/screen_wakelock_service.dart';

class ActiveDriveResult {
  final DateTime startTime;
  final DateTime endTime;
  final int elapsedSeconds;
  final int durationMinutes;

  const ActiveDriveResult({
    required this.startTime,
    required this.endTime,
    required this.elapsedSeconds,
    required this.durationMinutes,
  });
}

class ActiveDriveProvider with ChangeNotifier {
  static const _kIsTracking = 'active_drive_is_tracking';
  static const _kStartMs = 'active_drive_start_ms';
  static const _kPausedMs = 'active_drive_paused_ms';
  static const _kIsPaused = 'active_drive_is_paused';
  static const _kPauseStartMs = 'active_drive_pause_start_ms';
  static const _kKeepAwake = 'active_drive_keep_awake';
  static const _kLearnerId = 'active_drive_learner_id';

  bool _isTracking = false;
  bool _isPaused = false;
  bool _keepScreenAwake = false;
  bool _isRestored = false;
  DateTime? _startTime;
  DateTime? _pauseStartedAt;
  int _accumulatedPausedMs = 0;
  String? _activeLearnerId;
  Timer? _uiTicker;

  ActiveDriveProvider() {
    restoreActiveDrive();
  }

  bool get isTracking => _isTracking;
  bool get isPaused => _isPaused;
  bool get keepScreenAwake => _keepScreenAwake;
  bool get isRestored => _isRestored;
  DateTime? get startTime => _startTime;
  String? get activeLearnerId => _activeLearnerId;

  /// Wall-clock epoch ms representing the effective start of an active
  /// (unpaused) drive: `startTime + accumulatedPausedMs`.
  int? get effectiveStartEpochMs {
    if (!_isTracking || _startTime == null) return null;
    return _startTime!.millisecondsSinceEpoch + _accumulatedPausedMs;
  }

  /// Computes exact active elapsed seconds from wall-clock timestamps,
  /// immune to screen lock, app backgrounding, or OS process eviction.
  int get elapsedSeconds {
    if (!_isTracking || _startTime == null) return 0;
    final reference = (_isPaused && _pauseStartedAt != null)
        ? _pauseStartedAt!
        : DateTime.now();
    final activeMs =
        reference.difference(_startTime!).inMilliseconds - _accumulatedPausedMs;
    if (activeMs <= 0) return 0;
    return activeMs ~/ 1000;
  }

  String get formattedTime {
    final total = elapsedSeconds;
    final hours = total ~/ 3600;
    final minutes = (total % 3600) ~/ 60;
    final seconds = total % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Restores an in-progress drive if the app was closed or evicted mid-session.
  Future<void> restoreActiveDrive() async {
    final prefs = await SharedPreferences.getInstance();
    _keepScreenAwake = prefs.getBool(_kKeepAwake) ?? false;

    final wasTracking = prefs.getBool(_kIsTracking) ?? false;
    final startMs = prefs.getInt(_kStartMs);

    if (wasTracking && startMs != null) {
      _isTracking = true;
      _startTime = DateTime.fromMillisecondsSinceEpoch(startMs);
      _accumulatedPausedMs = prefs.getInt(_kPausedMs) ?? 0;
      _isPaused = prefs.getBool(_kIsPaused) ?? false;
      final pauseStartMs = prefs.getInt(_kPauseStartMs);
      _pauseStartedAt = pauseStartMs != null
          ? DateTime.fromMillisecondsSinceEpoch(pauseStartMs)
          : null;
      _activeLearnerId = prefs.getString(_kLearnerId);

      if (!_isPaused) {
        _startUiTicker();
      }
      await ScreenWakelockService.setEnabled(_keepScreenAwake);
    }

    _isRestored = true;
    notifyListeners();
  }

  /// Starts tracking a new drive. If a drive is already active (e.g., resuming
  /// after returning from HomeScreen), leaves the running drive untouched.
  Future<void> startTracking({String? learnerId, DateTime? customStartTime}) async {
    if (_isTracking && _startTime != null) {
      if (!_isPaused && _uiTicker == null) {
        _startUiTicker();
      }
      await ScreenWakelockService.setEnabled(_keepScreenAwake);
      notifyListeners();
      return;
    }

    _isTracking = true;
    _isPaused = false;
    _startTime = customStartTime ?? DateTime.now();
    _pauseStartedAt = null;
    _accumulatedPausedMs = 0;
    _activeLearnerId = learnerId;

    _startUiTicker();
    await _persistState();
    await ScreenWakelockService.setEnabled(_keepScreenAwake);
    notifyListeners();
  }

  Future<void> pauseTracking() async {
    if (!_isTracking || _isPaused) return;
    _isPaused = true;
    _pauseStartedAt = DateTime.now();
    _uiTicker?.cancel();
    _uiTicker = null;
    await _persistState();
    notifyListeners();
  }

  Future<void> resumeTracking() async {
    if (!_isTracking || !_isPaused) return;
    if (_pauseStartedAt != null) {
      final pauseDelta = DateTime.now().difference(_pauseStartedAt!).inMilliseconds;
      if (pauseDelta > 0) {
        _accumulatedPausedMs += pauseDelta;
      }
    }
    _isPaused = false;
    _pauseStartedAt = null;
    _startUiTicker();
    await _persistState();
    notifyListeners();
  }

  Future<void> togglePause() async {
    if (_isPaused) {
      await resumeTracking();
    } else {
      await pauseTracking();
    }
  }

  Future<void> setKeepScreenAwake(bool enabled) async {
    _keepScreenAwake = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kKeepAwake, enabled);
    await ScreenWakelockService.setEnabled(enabled && _isTracking);
    notifyListeners();
  }

  /// Returns a snapshot of the active drive without clearing or stopping it.
  ActiveDriveResult? snapshotCurrentDrive() {
    if (!_isTracking || _startTime == null) return null;

    final seconds = elapsedSeconds;
    final start = _startTime!;
    final end = (_isPaused && _pauseStartedAt != null)
        ? _pauseStartedAt!
        : DateTime.now();
    final durationMinutes = seconds >= 30 ? (seconds / 60).round() : 0;

    return ActiveDriveResult(
      startTime: start,
      endTime: end,
      elapsedSeconds: seconds,
      durationMinutes: durationMinutes,
    );
  }

  /// Stops tracking and returns wall-clock session results for DriveSummaryScreen.
  Future<ActiveDriveResult?> stopTracking() async {
    final result = snapshotCurrentDrive();
    if (result == null) return null;

    await _clearState();
    return result;
  }

  /// Cancels and discards the current active drive without logging.
  Future<void> discardTracking() async {
    await _clearState();
  }

  void _startUiTicker() {
    _uiTicker?.cancel();
    _uiTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      notifyListeners();
    });
  }

  Future<void> _persistState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kIsTracking, _isTracking);
    if (_startTime != null) {
      await prefs.setInt(_kStartMs, _startTime!.millisecondsSinceEpoch);
    }
    await prefs.setInt(_kPausedMs, _accumulatedPausedMs);
    await prefs.setBool(_kIsPaused, _isPaused);
    if (_pauseStartedAt != null) {
      await prefs.setInt(_kPauseStartMs, _pauseStartedAt!.millisecondsSinceEpoch);
    } else {
      await prefs.remove(_kPauseStartMs);
    }
    if (_activeLearnerId != null) {
      await prefs.setString(_kLearnerId, _activeLearnerId!);
    } else {
      await prefs.remove(_kLearnerId);
    }
  }

  Future<void> _clearState() async {
    _isTracking = false;
    _isPaused = false;
    _startTime = null;
    _pauseStartedAt = null;
    _accumulatedPausedMs = 0;
    _activeLearnerId = null;
    _uiTicker?.cancel();
    _uiTicker = null;

    await ScreenWakelockService.setEnabled(false);

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kIsTracking);
    await prefs.remove(_kStartMs);
    await prefs.remove(_kPausedMs);
    await prefs.remove(_kIsPaused);
    await prefs.remove(_kPauseStartMs);
    await prefs.remove(_kLearnerId);

    notifyListeners();
  }

  @override
  void dispose() {
    _uiTicker?.cancel();
    super.dispose();
  }
}
