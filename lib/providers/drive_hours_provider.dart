import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../models/learner_profile.dart';
import '../models/drive_log.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/supervisor_access.dart';

class DriveHoursProvider extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper();

  LearnerProfile? _currentLearner;
  List<LearnerProfile> _allLearners = [];
  List<DriveLog> _logs = [];
  bool _isLoaded = false;
  
  LearnerProfile? get currentLearner => _currentLearner;
  List<LearnerProfile> get allLearners => _allLearners;
  List<DriveLog> get logs => _logs;
  bool get isLoaded => _isLoaded;

  int get totalDayMinutes => _currentLearner?.totalDayMinutes ?? 0;
  int get totalNightMinutes => _currentLearner?.totalNightMinutes ?? 0;
  int get totalMinutes => totalDayMinutes + totalNightMinutes;

  Future<void> loadLearnerAndLogs(String learnerId) async {
    _allLearners = await _db.getAllLearnerProfiles();
    try {
      _currentLearner = _allLearners.firstWhere((p) => p.learnerId == learnerId);
    } catch (e) {
      _currentLearner = null;
    }

    if (_currentLearner != null) {
      _logs = await _db.getDriveLogsForLearner(learnerId);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_learner_id', learnerId);
    }
    notifyListeners();
  }

  Future<void> switchLearner(String learnerId) async {
    await loadLearnerAndLogs(learnerId);
  }

  Future<void> addNewLearner(String name) async {
    final prefs = await SharedPreferences.getInstance();
    String? uid = prefs.getString('local_supervisor_uid');
    if (uid == null || uid.isEmpty) {
      uid = const Uuid().v4();
      await prefs.setString('local_supervisor_uid', uid);
    }
    final learnerId = const Uuid().v4();
    final randomCode = (1000 + (DateTime.now().millisecondsSinceEpoch % 9000)).toString();
    final learnerCode = 'SHTG-$randomCode';
    
    final profile = LearnerProfile(
      learnerId: learnerId,
      name: name.trim(),
      learnerCode: learnerCode,
      createdBy: uid,
      createdTimestamp: DateTime.now(),
    );
    
    final access = SupervisorAccess(
      accessId: const Uuid().v4(),
      learnerId: learnerId,
      supervisorUid: uid,
      role: 'primary',
      addedTimestamp: DateTime.now(),
    );
    
    await _db.insertLearnerProfile(profile);
    await _db.insertSupervisorAccess(access);
    
    await loadLearnerAndLogs(learnerId);
  }

  Future<void> updateLearnerName(String newName) async {
    if (_currentLearner != null) {
      final updatedProfile = LearnerProfile(
        learnerId: _currentLearner!.learnerId,
        name: newName,
        learnerCode: _currentLearner!.learnerCode,
        createdBy: _currentLearner!.createdBy,
        totalDayMinutes: _currentLearner!.totalDayMinutes,
        totalNightMinutes: _currentLearner!.totalNightMinutes,
        latestDriveNumber: _currentLearner!.latestDriveNumber,
        createdTimestamp: _currentLearner!.createdTimestamp,
      );
      await _db.updateLearnerProfile(updatedProfile);
      _currentLearner = updatedProfile;
      notifyListeners();
    }
  }

  Future<void> deleteCurrentLearner() async {
    if (_currentLearner != null) {
      // For a real app, you'd only delete local access or delete the learner from Firestore if primary.
      // We'll just wipe local database entries for this learner for now.
      final db = await _db.database;
      await db.delete('driveLogs', where: 'learnerId = ?', whereArgs: [_currentLearner!.learnerId]);
      await db.delete('supervisorAccess', where: 'learnerId = ?', whereArgs: [_currentLearner!.learnerId]);
      await db.delete('learnerProfiles', where: 'learnerId = ?', whereArgs: [_currentLearner!.learnerId]);
      
      _allLearners = await _db.getAllLearnerProfiles();
      if (_allLearners.isEmpty) {
        _currentLearner = null;
        _logs = [];
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove('current_learner_id');
      } else {
        await loadLearnerAndLogs(_allLearners.first.learnerId);
      }
      notifyListeners();
    }
  }

  Future<void> addDriveLog(DriveLog log) async {
    await _db.insertDriveLog(log);
    if (_currentLearner != null && log.learnerId == _currentLearner!.learnerId) {
      await loadLearnerAndLogs(_currentLearner!.learnerId);
    }
  }

  Future<void> updateDriveLog(DriveLog oldLog, DriveLog newLog) async {
    await _db.updateDriveLog(oldLog, newLog);
    await loadLearnerAndLogs(oldLog.learnerId);
  }

  Future<void> deleteDriveLog(DriveLog log) async {
    await _db.deleteDriveLog(log);
    await loadLearnerAndLogs(log.learnerId);
  }

  Future<void> wipeData() async {
    await _db.clearDatabase();
    _currentLearner = null;
    _allLearners = [];
    _logs = [];
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_learner_id');
    notifyListeners();
  }

  Future<void> reloadCurrentLearner() async {
    if (_currentLearner != null) {
      await loadLearnerAndLogs(_currentLearner!.learnerId);
    }
  }

  Future<bool> ensureInitialLearner() async {
    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getString('current_learner_id');
    
    _allLearners = await _db.getAllLearnerProfiles();
    
    if (savedId != null && _allLearners.any((p) => p.learnerId == savedId)) {
      await loadLearnerAndLogs(savedId);
      _isLoaded = true;
      notifyListeners();
      return true;
    } else if (_allLearners.isNotEmpty) {
      await loadLearnerAndLogs(_allLearners.first.learnerId);
      _isLoaded = true;
      notifyListeners();
      return true;
    } else {
      _isLoaded = true;
      notifyListeners();
      return false;
    }
  }
}
