import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../data/database_helper.dart';
import '../models/learner_profile.dart';
import '../models/supervisor_access.dart';
import '../models/supervisor_profile.dart';
import '../models/drive_log.dart';

class DriveHoursProvider extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper();

  LearnerProfile? _currentLearner;
  List<LearnerProfile> _allLearners = [];
  List<SupervisorProfile> _supervisors = [];
  List<DriveLog> _logs = [];
  bool _isLoaded = false;

  LearnerProfile? get currentLearner => _currentLearner;
  List<LearnerProfile> get allLearners => _allLearners;
  List<SupervisorProfile> get supervisors => _supervisors;
  List<DriveLog> get logs => _logs;
  bool get isLoaded => _isLoaded;

  SupervisorProfile? get defaultSupervisor {
    if (_supervisors.isEmpty) return null;
    final defaults = _supervisors.where((s) => s.isDefault);
    return defaults.isNotEmpty ? defaults.first : _supervisors.first;
  }

  int get totalDayMinutes => _currentLearner?.totalDayMinutes ?? 0;
  int get totalNightMinutes => _currentLearner?.totalNightMinutes ?? 0;
  int get totalMinutes => totalDayMinutes + totalNightMinutes;

  Future<void> loadSupervisors() async {
    _supervisors = await _db.getAllSupervisors();
    if (_supervisors.isEmpty) {
      // Auto-seed from legacy SharedPreferences supervisor_name if present
      final prefs = await SharedPreferences.getInstance();
      final legacyName = (prefs.getString('supervisor_name') ?? '').trim();
      if (legacyName.isNotEmpty && legacyName != 'Local Supervisor') {
        final legacyUid =
            prefs.getString('local_supervisor_uid') ?? const Uuid().v4();
        final seeded = SupervisorProfile(
          supervisorId: legacyUid,
          name: legacyName,
          isDefault: true,
          createdTimestamp: DateTime.now(),
        );
        await _db.insertSupervisor(seeded);
        _supervisors = await _db.getAllSupervisors();
      }
    }
  }

  Future<SupervisorProfile> addSupervisor({
    required String name,
    String initials = '',
    String relationship = 'Parent / Guardian',
    bool makeDefault = false,
  }) async {
    final shouldBeDefault = makeDefault || _supervisors.isEmpty;
    final profile = SupervisorProfile(
      supervisorId: const Uuid().v4(),
      name: name.trim(),
      initials: initials.trim(),
      relationship: relationship.trim().isEmpty
          ? 'Parent / Guardian'
          : relationship.trim(),
      isDefault: shouldBeDefault,
      createdTimestamp: DateTime.now(),
    );
    await _db.insertSupervisor(profile);
    if (shouldBeDefault) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('supervisor_name', profile.name);
      await prefs.setString('local_supervisor_uid', profile.supervisorId);
    }
    await loadSupervisors();
    notifyListeners();
    return profile;
  }

  Future<void> updateSupervisor(SupervisorProfile supervisor) async {
    await _db.updateSupervisor(supervisor);
    if (supervisor.isDefault) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('supervisor_name', supervisor.name);
      await prefs.setString('local_supervisor_uid', supervisor.supervisorId);
    }
    await loadSupervisors();
    notifyListeners();
  }

  Future<void> setDefaultSupervisor(String supervisorId) async {
    await _db.setDefaultSupervisor(supervisorId);
    await loadSupervisors();
    final def = defaultSupervisor;
    if (def != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('supervisor_name', def.name);
      await prefs.setString('local_supervisor_uid', def.supervisorId);
    }
    notifyListeners();
  }

  Future<void> deleteSupervisor(String supervisorId) async {
    await _db.deleteSupervisor(supervisorId);
    await loadSupervisors();
    if (_supervisors.isNotEmpty && !_supervisors.any((s) => s.isDefault)) {
      await setDefaultSupervisor(_supervisors.first.supervisorId);
    } else {
      notifyListeners();
    }
  }

  Future<void> loadLearnerAndLogs(String learnerId) async {
    await loadSupervisors();
    _allLearners = await _db.getAllLearnerProfiles();
    try {
      _currentLearner =
          _allLearners.firstWhere((p) => p.learnerId == learnerId);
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

  Future<void> addNewLearner(
    String name, {
    DateTime? permitIssueDate,
    String vehicleIconId = 'sedan',
    String vehicleColorHex = '#1E8E5A',
  }) async {
    final prefs = await SharedPreferences.getInstance();
    String? uid = defaultSupervisor?.supervisorId ??
        prefs.getString('local_supervisor_uid');
    if (uid == null || uid.isEmpty) {
      uid = const Uuid().v4();
      await prefs.setString('local_supervisor_uid', uid);
    }
    final learnerId = const Uuid().v4();
    final randomCode =
        (1000 + (DateTime.now().millisecondsSinceEpoch % 9000)).toString();
    final learnerCode = 'SHTG-$randomCode';

    final profile = LearnerProfile(
      learnerId: learnerId,
      name: name.trim(),
      learnerCode: learnerCode,
      createdBy: uid,
      createdTimestamp: DateTime.now(),
      permitIssueDate: permitIssueDate,
      vehicleIconId: vehicleIconId,
      vehicleColorHex: vehicleColorHex,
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
      await updateLearnerDetails(name: newName.trim());
    }
  }

  Future<void> updateLearnerDetails({
    String? name,
    DateTime? permitIssueDate,
    bool clearPermitIssueDate = false,
    String? vehicleIconId,
    String? vehicleColorHex,
  }) async {
    if (_currentLearner == null) return;
    final updatedProfile = _currentLearner!.copyWith(
      name: name,
      permitIssueDate: permitIssueDate,
      clearPermitIssueDate: clearPermitIssueDate,
      vehicleIconId: vehicleIconId,
      vehicleColorHex: vehicleColorHex,
    );
    await _db.updateLearnerProfile(updatedProfile);
    _currentLearner = updatedProfile;
    _allLearners = await _db.getAllLearnerProfiles();
    notifyListeners();
  }

  Future<void> deleteCurrentLearner() async {
    if (_currentLearner != null) {
      await _db.deleteLearnerCascade(_currentLearner!.learnerId);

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
    _supervisors = [];
    _logs = [];
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_learner_id');
    await prefs.remove('supervisor_name');
    notifyListeners();
  }

  Future<void> reloadCurrentLearner() async {
    if (_currentLearner != null) {
      await loadLearnerAndLogs(_currentLearner!.learnerId);
    }
  }

  Future<bool> ensureInitialLearner() async {
    await loadSupervisors();
    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getString('current_learner_id');

    _allLearners = await _db.getAllLearnerProfiles();

    if (_allLearners.isEmpty) {
      _currentLearner = null;
      _logs = [];
      _isLoaded = true;
      notifyListeners();
      return false;
    }

    final target = (savedId != null && _allLearners.any((p) => p.learnerId == savedId))
        ? _allLearners.firstWhere((p) => p.learnerId == savedId)
        : _allLearners.first;

    _currentLearner = target;
    _logs = await _db.getDriveLogsForLearner(target.learnerId);
    if (savedId != target.learnerId) {
      await prefs.setString('current_learner_id', target.learnerId);
    }
    _isLoaded = true;
    notifyListeners();
    return true;
  }
}
