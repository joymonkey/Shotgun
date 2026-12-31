import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/learner_profile.dart';
import '../models/supervisor_access.dart';
import '../models/supervisor_profile.dart';
import '../models/drive_log.dart';
import '../models/curriculum.dart';

class MergeStats {
  final int drivesAdded;
  final int drivesUpdated;
  final int evaluationsMerged;
  final int badgesMerged;

  const MergeStats({
    required this.drivesAdded,
    required this.drivesUpdated,
    required this.evaluationsMerged,
    required this.badgesMerged,
  });
}

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  @visibleForTesting
  static void setDatabaseForTesting(Database? db) {
    _database = db;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'storrow_proof.db');
    return await openDatabase(
      path,
      version: 4,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await _createTables(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('DROP TABLE IF EXISTS driving_locations');
      await db.execute('DROP TABLE IF EXISTS driving_sessions');
      await db.execute('DROP TABLE IF EXISTS drivers');
      await _createTables(db);
      return;
    }

    if (oldVersion < 3) {
      await _createCurriculumTables(db);
    }

    if (oldVersion < 4) {
      await _upgradeToV4(db);
    }
  }

  Future<void> _upgradeToV4(Database db) async {
    await _addColumnIfMissing(db, 'learnerProfiles', 'permitIssueDate', 'TEXT');
    await _addColumnIfMissing(
        db, 'learnerProfiles', 'vehicleIconId', "TEXT DEFAULT 'sedan'");
    await _addColumnIfMissing(
        db, 'learnerProfiles', 'vehicleColorHex', "TEXT DEFAULT '#1E8E5A'");
    await _addColumnIfMissing(db, 'driveLogs', 'roadTypes', "TEXT DEFAULT ''");
    await _createSupervisorsTable(db);
  }

  Future<void> _addColumnIfMissing(
    Database db,
    String table,
    String column,
    String definition,
  ) async {
    final columns = await db.rawQuery('PRAGMA table_info($table)');
    final exists = columns.any((c) => c['name'] == column);
    if (!exists) {
      await db.execute('ALTER TABLE $table ADD COLUMN $column $definition');
    }
  }

  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS learnerProfiles(
        learnerId TEXT PRIMARY KEY,
        name TEXT,
        learnerCode TEXT,
        createdBy TEXT,
        totalDayMinutes INTEGER,
        totalNightMinutes INTEGER,
        latestDriveNumber INTEGER,
        createdTimestamp TEXT,
        permitIssueDate TEXT,
        vehicleIconId TEXT DEFAULT 'sedan',
        vehicleColorHex TEXT DEFAULT '#1E8E5A'
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS supervisorAccess(
        accessId TEXT PRIMARY KEY,
        learnerId TEXT,
        supervisorUid TEXT,
        role TEXT,
        addedTimestamp TEXT
      )
    ''');

    await _createSupervisorsTable(db);

    await db.execute('''
      CREATE TABLE IF NOT EXISTS driveLogs(
        logId TEXT PRIMARY KEY,
        learnerId TEXT,
        driveNumber INTEGER,
        supervisorUid TEXT,
        supervisorName TEXT,
        startTime TEXT,
        endTime TEXT,
        dayMinutes INTEGER,
        nightMinutes INTEGER,
        weather TEXT,
        notes TEXT,
        location TEXT,
        roadTypes TEXT DEFAULT '',
        verified INTEGER
      )
    ''');

    await _createCurriculumTables(db);
  }

  Future<void> _createSupervisorsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS supervisors(
        supervisorId TEXT PRIMARY KEY,
        name TEXT,
        initials TEXT,
        relationship TEXT,
        isDefault INTEGER,
        createdTimestamp TEXT
      )
    ''');
  }

  Future<void> _createCurriculumTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS driveSessionEvaluations(
        evaluationId TEXT PRIMARY KEY,
        logId TEXT,
        learnerId TEXT,
        taskId TEXT,
        rating INTEGER,
        notes TEXT,
        timestamp TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS learnerTaskProgress(
        learnerId TEXT,
        taskId TEXT,
        highestRating INTEGER,
        lastRating INTEGER,
        timesPracticed INTEGER,
        isMastered INTEGER,
        lastPracticedTimestamp TEXT,
        PRIMARY KEY (learnerId, taskId)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS learnerBadges(
        badgeId TEXT,
        learnerId TEXT,
        phaseId TEXT,
        badgeName TEXT,
        earnedTimestamp TEXT,
        PRIMARY KEY (learnerId, badgeId)
      )
    ''');
  }

  // --- Supervisor Profile Operations ---
  Future<void> insertSupervisor(SupervisorProfile supervisor) async {
    final db = await database;
    if (supervisor.isDefault) {
      await db.update('supervisors', {'isDefault': 0});
    }
    await db.insert(
      'supervisors',
      supervisor.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<SupervisorProfile>> getAllSupervisors() async {
    final db = await database;
    final maps = await db.query(
      'supervisors',
      orderBy: 'isDefault DESC, createdTimestamp ASC',
    );
    return List.generate(maps.length, (i) => SupervisorProfile.fromMap(maps[i]));
  }

  Future<void> updateSupervisor(SupervisorProfile supervisor) async {
    final db = await database;
    if (supervisor.isDefault) {
      await db.update('supervisors', {'isDefault': 0});
    }
    await db.update(
      'supervisors',
      supervisor.toMap(),
      where: 'supervisorId = ?',
      whereArgs: [supervisor.supervisorId],
    );
  }

  Future<void> setDefaultSupervisor(String supervisorId) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.update('supervisors', {'isDefault': 0});
      await txn.update(
        'supervisors',
        {'isDefault': 1},
        where: 'supervisorId = ?',
        whereArgs: [supervisorId],
      );
    });
  }

  Future<void> deleteSupervisor(String supervisorId) async {
    final db = await database;
    await db.delete(
      'supervisors',
      where: 'supervisorId = ?',
      whereArgs: [supervisorId],
    );
  }

  // --- Learner Profile Operations ---
  Future<void> insertLearnerProfile(LearnerProfile profile) async {
    final db = await database;
    await db.insert('learnerProfiles', profile.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<LearnerProfile?> getLearnerProfile(String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'learnerProfiles',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
    );
    if (maps.isNotEmpty) {
      return LearnerProfile.fromMap(maps.first);
    }
    return null;
  }

  Future<List<LearnerProfile>> getAllLearnerProfiles() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('learnerProfiles');
    return List.generate(maps.length, (i) => LearnerProfile.fromMap(maps[i]));
  }

  Future<void> updateLearnerProfile(LearnerProfile profile) async {
    final db = await database;
    await db.update(
      'learnerProfiles',
      profile.toMap(),
      where: 'learnerId = ?',
      whereArgs: [profile.learnerId],
    );
  }

  Future<void> deleteLearnerCascade(String learnerId) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('driveSessionEvaluations',
          where: 'learnerId = ?', whereArgs: [learnerId]);
      await txn.delete('learnerTaskProgress',
          where: 'learnerId = ?', whereArgs: [learnerId]);
      await txn.delete('learnerBadges',
          where: 'learnerId = ?', whereArgs: [learnerId]);
      await txn.delete('driveLogs',
          where: 'learnerId = ?', whereArgs: [learnerId]);
      await txn.delete('supervisorAccess',
          where: 'learnerId = ?', whereArgs: [learnerId]);
      await txn.delete('learnerProfiles',
          where: 'learnerId = ?', whereArgs: [learnerId]);
    });
  }

  // --- Supervisor Access Operations ---
  Future<void> insertSupervisorAccess(SupervisorAccess access) async {
    final db = await database;
    await db.insert('supervisorAccess', access.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<SupervisorAccess>> getSupervisorAccessesForLearner(
      String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'supervisorAccess',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
    );
    return List.generate(maps.length, (i) => SupervisorAccess.fromMap(maps[i]));
  }

  // --- Drive Log Operations ---
  Future<void> insertDriveLog(DriveLog log) async {
    final db = await database;
    await db.insert('driveLogs', log.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
    await recalculateLearnerTotals(log.learnerId);
  }

  Future<void> updateDriveLog(DriveLog oldLog, DriveLog newLog) async {
    final db = await database;
    await db.update(
      'driveLogs',
      newLog.toMap(),
      where: 'logId = ?',
      whereArgs: [oldLog.logId],
    );
    await recalculateLearnerTotals(newLog.learnerId);
  }

  Future<void> deleteDriveLog(DriveLog log) async {
    final db = await database;
    await db.delete(
      'driveLogs',
      where: 'logId = ?',
      whereArgs: [log.logId],
    );

    await db.delete(
      'driveSessionEvaluations',
      where: 'logId = ?',
      whereArgs: [log.logId],
    );

    await recalculateLearnerTaskProgress(log.learnerId);
    await reindexDriveNumbersChronologically(log.learnerId);
  }

  Future<List<DriveLog>> getDriveLogsForLearner(String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'driveLogs',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
      orderBy: 'startTime DESC',
    );
    return List.generate(maps.length, (i) => DriveLog.fromMap(maps[i]));
  }

  Future<DriveLog?> getDriveLogById(String logId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'driveLogs',
      where: 'logId = ?',
      whereArgs: [logId],
    );
    if (maps.isNotEmpty) {
      return DriveLog.fromMap(maps.first);
    }
    return null;
  }

  Future<List<String>> getPreviousLocations(String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.rawQuery(
      'SELECT DISTINCT location FROM driveLogs WHERE learnerId = ? AND location != ""',
      [learnerId],
    );
    return maps.map((e) => e['location'] as String).toList();
  }

  Future<void> recalculateLearnerTotals(String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> logs = await db.query(
      'driveLogs',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
    );

    int totalDay = 0;
    int totalNight = 0;
    int maxDriveNum = 0;

    for (final map in logs) {
      totalDay += (map['dayMinutes'] as int?) ?? 0;
      totalNight += (map['nightMinutes'] as int?) ?? 0;
      final driveNum = (map['driveNumber'] as int?) ?? 0;
      if (driveNum > maxDriveNum) {
        maxDriveNum = driveNum;
      }
    }

    final profile = await getLearnerProfile(learnerId);
    if (profile != null) {
      final updatedProfile = profile.copyWith(
        totalDayMinutes: totalDay,
        totalNightMinutes: totalNight,
        latestDriveNumber: maxDriveNum,
      );
      await updateLearnerProfile(updatedProfile);
    }
  }

  Future<void> reindexDriveNumbersChronologically(String learnerId) async {
    final db = await database;
    final maps = await db.query(
      'driveLogs',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
      orderBy: 'startTime ASC',
    );
    final batch = db.batch();
    for (int i = 0; i < maps.length; i++) {
      batch.update(
        'driveLogs',
        {'driveNumber': i + 1},
        where: 'logId = ?',
        whereArgs: [maps[i]['logId']],
      );
    }
    await batch.commit(noResult: true);
    await recalculateLearnerTotals(learnerId);
  }

  Future<void> upsertDriveLogs(String learnerId, List<DriveLog> logs) async {
    final db = await database;
    final batch = db.batch();
    for (final log in logs) {
      batch.insert(
        'driveLogs',
        log.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
    await reindexDriveNumbersChronologically(learnerId);
  }

  /// Merges incoming offline backup/share data into [targetLearnerId] using UUID
  /// deduplication, chronologically re-indexes drive numbers, and recalculates
  /// totals & curriculum mastery.
  Future<MergeStats> mergeLearnerBackupData({
    required String targetLearnerId,
    required List<DriveLog> incomingLogs,
    required List<TaskEvaluation> incomingEvaluations,
    required List<LearnerBadge> incomingBadges,
  }) async {
    final db = await database;

    final existingLogMaps = await db.query(
      'driveLogs',
      columns: ['logId'],
      where: 'learnerId = ?',
      whereArgs: [targetLearnerId],
    );
    final existingLogIds =
        existingLogMaps.map((m) => m['logId'] as String).toSet();

    int added = 0;
    int updated = 0;

    final batch = db.batch();

    for (final log in incomingLogs) {
      final normalized = log.copyWith(learnerId: targetLearnerId);
      if (existingLogIds.contains(normalized.logId)) {
        updated++;
      } else {
        added++;
      }
      batch.insert(
        'driveLogs',
        normalized.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    for (final eval in incomingEvaluations) {
      final normalizedEval = TaskEvaluation(
        evaluationId: eval.evaluationId,
        logId: eval.logId,
        learnerId: targetLearnerId,
        taskId: eval.taskId,
        rating: eval.rating,
        notes: eval.notes,
        timestamp: eval.timestamp,
      );
      batch.insert(
        'driveSessionEvaluations',
        normalizedEval.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    for (final badge in incomingBadges) {
      final normalizedBadge = LearnerBadge(
        badgeId: badge.badgeId,
        learnerId: targetLearnerId,
        phaseId: badge.phaseId,
        badgeName: badge.badgeName,
        earnedTimestamp: badge.earnedTimestamp,
      );
      batch.insert(
        'learnerBadges',
        normalizedBadge.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
    await reindexDriveNumbersChronologically(targetLearnerId);
    await recalculateLearnerTaskProgress(targetLearnerId);

    return MergeStats(
      drivesAdded: added,
      drivesUpdated: updated,
      evaluationsMerged: incomingEvaluations.length,
      badgesMerged: incomingBadges.length,
    );
  }

  // --- Curriculum & Evaluation Operations ---
  Future<void> insertTaskEvaluation(TaskEvaluation eval) async {
    final db = await database;
    await db.insert(
      'driveSessionEvaluations',
      eval.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    await _updateProgressForSingleEvaluation(eval);
  }

  Future<void> replaceTaskEvaluationsForDrive(
      String logId, String learnerId, List<TaskEvaluation> evals) async {
    final db = await database;
    final batch = db.batch();
    batch.delete(
      'driveSessionEvaluations',
      where: 'logId = ?',
      whereArgs: [logId],
    );
    for (final eval in evals) {
      batch.insert(
        'driveSessionEvaluations',
        eval.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
    await recalculateLearnerTaskProgress(learnerId);
  }

  Future<void> deleteEvaluationsForDrive(String logId, String learnerId) async {
    final db = await database;
    await db.delete(
      'driveSessionEvaluations',
      where: 'logId = ?',
      whereArgs: [logId],
    );
    await recalculateLearnerTaskProgress(learnerId);
  }

  Future<List<TaskEvaluation>> getEvaluationsForDrive(String logId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'driveSessionEvaluations',
      where: 'logId = ?',
      whereArgs: [logId],
      orderBy: 'timestamp DESC',
    );
    final all =
        List.generate(maps.length, (i) => TaskEvaluation.fromMap(maps[i]));
    final Map<String, TaskEvaluation> unique = {};
    for (final e in all) {
      unique.putIfAbsent(e.taskId, () => e);
    }
    return unique.values.toList();
  }

  Future<List<TaskEvaluation>> getEvaluationsForLearner(String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'driveSessionEvaluations',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
      orderBy: 'timestamp DESC',
    );
    return List.generate(maps.length, (i) => TaskEvaluation.fromMap(maps[i]));
  }

  Future<void> _updateProgressForSingleEvaluation(TaskEvaluation eval) async {
    final db = await database;
    final existing = await db.query(
      'learnerTaskProgress',
      where: 'learnerId = ? AND taskId = ?',
      whereArgs: [eval.learnerId, eval.taskId],
    );

    if (existing.isNotEmpty) {
      final current = TaskProgress.fromMap(existing.first);
      final highest = eval.rating > current.highestRating
          ? eval.rating
          : current.highestRating;
      final updated = TaskProgress(
        learnerId: eval.learnerId,
        taskId: eval.taskId,
        highestRating: highest,
        lastRating: eval.rating,
        timesPracticed: current.timesPracticed + 1,
        isMastered: highest >= 3,
        lastPracticedTimestamp: eval.timestamp,
      );
      await db.update(
        'learnerTaskProgress',
        updated.toMap(),
        where: 'learnerId = ? AND taskId = ?',
        whereArgs: [eval.learnerId, eval.taskId],
      );
    } else {
      final initial = TaskProgress(
        learnerId: eval.learnerId,
        taskId: eval.taskId,
        highestRating: eval.rating,
        lastRating: eval.rating,
        timesPracticed: 1,
        isMastered: eval.rating >= 3,
        lastPracticedTimestamp: eval.timestamp,
      );
      await db.insert('learnerTaskProgress', initial.toMap());
    }
  }

  Future<void> recalculateLearnerTaskProgress(String learnerId) async {
    final db = await database;
    final allEvals = await getEvaluationsForLearner(learnerId);

    final Map<String, List<TaskEvaluation>> grouped = {};
    for (final eval in allEvals) {
      grouped.putIfAbsent(eval.taskId, () => []).add(eval);
    }

    await db.delete(
      'learnerTaskProgress',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
    );

    final batch = db.batch();
    for (final entry in grouped.entries) {
      final taskId = entry.key;
      final evals = entry.value;

      int highest = 0;
      for (final e in evals) {
        if (e.rating > highest) highest = e.rating;
      }

      final latest = evals.first;

      final progress = TaskProgress(
        learnerId: learnerId,
        taskId: taskId,
        highestRating: highest,
        lastRating: latest.rating,
        timesPracticed: evals.length,
        isMastered: highest >= 3,
        lastPracticedTimestamp: latest.timestamp,
      );

      batch.insert('learnerTaskProgress', progress.toMap());
    }
    await batch.commit(noResult: true);
  }

  Future<List<TaskProgress>> getTaskProgressForLearner(String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'learnerTaskProgress',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
    );
    return List.generate(maps.length, (i) => TaskProgress.fromMap(maps[i]));
  }

  // --- Badge Operations ---
  Future<List<LearnerBadge>> getBadgesForLearner(String learnerId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'learnerBadges',
      where: 'learnerId = ?',
      whereArgs: [learnerId],
      orderBy: 'earnedTimestamp ASC',
    );
    return List.generate(maps.length, (i) => LearnerBadge.fromMap(maps[i]));
  }

  Future<void> insertBadge(LearnerBadge badge) async {
    final db = await database;
    await db.insert(
      'learnerBadges',
      badge.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> clearDatabase() async {
    final db = await database;
    await db.delete('driveSessionEvaluations');
    await db.delete('learnerTaskProgress');
    await db.delete('learnerBadges');
    await db.delete('driveLogs');
    await db.delete('supervisorAccess');
    await db.delete('supervisors');
    await db.delete('learnerProfiles');
  }
}
