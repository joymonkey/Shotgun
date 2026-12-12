import 'dart:async';
import 'package:flutter/material.dart';

class ActiveDriveProvider with ChangeNotifier {
  bool _isTracking = false;
  DateTime? _startTime;
  int _elapsedSeconds = 0;
  Timer? _timer;

  bool get isTracking => _isTracking;
  int get elapsedSeconds => _elapsedSeconds;
  DateTime? get startTime => _startTime;
  
  String get formattedTime {
    int hours = _elapsedSeconds ~/ 3600;
    int minutes = (_elapsedSeconds % 3600) ~/ 60;
    int seconds = _elapsedSeconds % 60;
    
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void startTracking() {
    _isTracking = true;
    _startTime = DateTime.now();
    _elapsedSeconds = 0;
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _elapsedSeconds++;
      notifyListeners();
    });
    
    notifyListeners();
  }

  /// Stops tracking and returns the total elapsed minutes and the start time.
  /// Used to pass data to the post-drive summary screen.
  Map<String, dynamic>? stopTracking() {
    if (!_isTracking || _startTime == null) return null;
    
    _isTracking = false;
    _timer?.cancel();
    
    final endTime = DateTime.now();
    final durationMinutes = _elapsedSeconds ~/ 60;
    
    final result = {
      'startTime': _startTime,
      'endTime': endTime,
      'durationMinutes': durationMinutes,
    };
    
    _startTime = null;
    _elapsedSeconds = 0;
    notifyListeners();
    
    return result;
  }
}
