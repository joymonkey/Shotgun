import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../config/app_config.dart';
import '../data/database_helper.dart';
import '../models/curriculum.dart';
import '../models/drive_log.dart';
import '../models/learner_profile.dart';

class ShotgunBackupPackage {
  final int version;
  final DateTime exportedAt;
  final String learnerName;
  final List<DriveLog> driveLogs;
  final List<TaskEvaluation> evaluations;
  final List<LearnerBadge> badges;

  const ShotgunBackupPackage({
    required this.version,
    required this.exportedAt,
    required this.learnerName,
    required this.driveLogs,
    required this.evaluations,
    required this.badges,
  });
}

class BackupImportResult {
  final bool success;
  final String fileName;
  final String? sourceLearnerName;
  final int drivesAdded;
  final int drivesUpdated;
  final int evaluationsMerged;
  final int badgesMerged;
  final String? errorMessage;

  const BackupImportResult({
    required this.success,
    required this.fileName,
    this.sourceLearnerName,
    this.drivesAdded = 0,
    this.drivesUpdated = 0,
    this.evaluationsMerged = 0,
    this.badgesMerged = 0,
    this.errorMessage,
  });
}

class ShotgunBackupService {
  static const String formatIdentifier = 'shotgun_backup';
  static const int currentVersion = 1;
  static const int maxBackupBytes = 10 * 1024 * 1024; // 10 MB
  static const int maxRecordsPerList = 5000;

  /// Pure serialization helper (unit-testable without platform channels).
  static String encodeBackupJson({
    required LearnerProfile learner,
    required List<DriveLog> logs,
    required List<TaskEvaluation> evaluations,
    required List<LearnerBadge> badges,
  }) {
    final sortedLogs = List<DriveLog>.from(logs)
      ..sort((a, b) => a.startTime.compareTo(b.startTime));

    final payload = {
      'format': formatIdentifier,
      'version': currentVersion,
      'app': AppConfig.fullName,
      'exportedAt': DateTime.now().toIso8601String(),
      'learner': learner.toMap(),
      'driveLogs': sortedLogs.map((l) => l.toMap()).toList(),
      'evaluations': evaluations.map((e) => e.toMap()).toList(),
      'badges': badges.map((b) => b.toMap()).toList(),
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Pure deserialization & validation helper (unit-testable).
  static ShotgunBackupPackage parseBackupJson(String rawJson) {
    if (utf8.encode(rawJson).length > maxBackupBytes) {
      throw const FormatException(
        'Backup file is too large (maximum 10 MB).',
      );
    }

    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Backup file is not a valid JSON object.');
    }
    if (decoded['format'] != formatIdentifier) {
      throw const FormatException(
        'This file is not a valid Shotgun (.shotgun) backup file.',
      );
    }

    final rawVersion = decoded['version'];
    if (rawVersion != null && rawVersion is! int) {
      throw const FormatException('Invalid backup version.');
    }
    final version = (rawVersion as int?) ?? 1;
    if (version < 1 || version > currentVersion) {
      throw FormatException(
        'Unsupported backup version ($version). Update the app and try again.',
      );
    }
    final exportedAt =
        DateTime.tryParse(decoded['exportedAt']?.toString() ?? '') ??
            DateTime.now();

    final learnerMap = decoded['learner'] as Map<String, dynamic>?;
    final learnerName = learnerMap?['name']?.toString() ?? 'Learner';

    final rawLogs = (decoded['driveLogs'] as List<dynamic>?) ?? const [];
    final rawEvals = (decoded['evaluations'] as List<dynamic>?) ?? const [];
    final rawBadges = (decoded['badges'] as List<dynamic>?) ?? const [];
    if (rawLogs.length > maxRecordsPerList ||
        rawEvals.length > maxRecordsPerList ||
        rawBadges.length > maxRecordsPerList) {
      throw const FormatException(
        'Backup file contains too many records to import safely.',
      );
    }

    final driveLogs = rawLogs
        .whereType<Map<String, dynamic>>()
        .map(DriveLog.fromMap)
        .toList();

    final evaluations = rawEvals
        .whereType<Map<String, dynamic>>()
        .map(TaskEvaluation.fromMap)
        .toList();

    final badges = rawBadges
        .whereType<Map<String, dynamic>>()
        .map(LearnerBadge.fromMap)
        .toList();

    return ShotgunBackupPackage(
      version: version,
      exportedAt: exportedAt,
      learnerName: learnerName,
      driveLogs: driveLogs,
      evaluations: evaluations,
      badges: badges,
    );
  }

  /// Exports a full `.shotgun` backup (drives + skill evaluations + badges) and
  /// opens the native OS share sheet so supervisors can Email, Save to Files,
  /// Quick Share, or AirDrop it cleanly offline.
  static Future<bool> exportAndShareBackup({
    required LearnerProfile learner,
    Rect? sharePositionOrigin,
  }) async {
    try {
      final db = DatabaseHelper();
      final logs = await db.getDriveLogsForLearner(learner.learnerId);
      final evaluations = await db.getEvaluationsForLearner(learner.learnerId);
      final badges = await db.getBadgesForLearner(learner.learnerId);

      final content = encodeBackupJson(
        learner: learner,
        logs: logs,
        evaluations: evaluations,
        badges: badges,
      );

      final tempDir = await getTemporaryDirectory();
      final sanitizedName = learner.name
          .trim()
          .replaceAll(RegExp(r'[^\w\s-]'), '')
          .replaceAll(' ', '_');
      final dateStamp = DateFormat('yyyyMMdd').format(DateTime.now());
      final fileName = '${sanitizedName}_Backup_$dateStamp.shotgun';
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsString(content);

      final shareResult = await Share.shareXFiles(
        [XFile(file.path, mimeType: 'application/json', name: fileName)],
        text:
            '${AppConfig.fullName} backup for ${learner.name} (${logs.length} drives, ${evaluations.length} skill ratings). Open in Shotgun to merge or restore.',
        subject: '${learner.name} — ${AppConfig.fullName} Backup',
        sharePositionOrigin: sharePositionOrigin,
      );

      return shareResult.status != ShareResultStatus.dismissed;
    } catch (e) {
      debugPrint('Error exporting .shotgun backup: $e');
      return false;
    }
  }

  /// Picks a `.shotgun` backup file (from Email attachments, Downloads, Drive,
  /// or AirDrop/Quick Share) and merges it into [targetLearnerId] using UUID
  /// deduplication.
  static Future<BackupImportResult> importAndMergeBackup({
    required String targetLearnerId,
  }) async {
    try {
      // Use FileType.any because mobile file pickers often do not register
      // custom extensions like ".shotgun" under FileType.custom.
      final pickerResult = await FilePicker.platform.pickFiles(
        type: FileType.any,
      );

      if (pickerResult == null || pickerResult.files.isEmpty) {
        return const BackupImportResult(
          success: false,
          fileName: '',
          errorMessage: 'No file selected.',
        );
      }

      final pickedFile = pickerResult.files.first;
      if (pickedFile.size > maxBackupBytes) {
        return BackupImportResult(
          success: false,
          fileName: pickedFile.name,
          errorMessage: 'The selected backup file is too large (max 10 MB).',
        );
      }
      String rawContent = '';

      if (pickedFile.bytes != null) {
        rawContent = utf8.decode(pickedFile.bytes!);
      } else if (pickedFile.path != null) {
        final file = File(pickedFile.path!);
        if (await file.length() > maxBackupBytes) {
          return BackupImportResult(
            success: false,
            fileName: pickedFile.name,
            errorMessage: 'The selected backup file is too large (max 10 MB).',
          );
        }
        rawContent = await file.readAsString();
      }

      if (rawContent.trim().isEmpty) {
        return BackupImportResult(
          success: false,
          fileName: pickedFile.name,
          errorMessage: 'The selected backup file is empty.',
        );
      }

      final package = parseBackupJson(rawContent);

      final stats = await DatabaseHelper().mergeLearnerBackupData(
        targetLearnerId: targetLearnerId,
        incomingLogs: package.driveLogs,
        incomingEvaluations: package.evaluations,
        incomingBadges: package.badges,
      );

      return BackupImportResult(
        success: true,
        fileName: pickedFile.name,
        sourceLearnerName: package.learnerName,
        drivesAdded: stats.drivesAdded,
        drivesUpdated: stats.drivesUpdated,
        evaluationsMerged: stats.evaluationsMerged,
        badgesMerged: stats.badgesMerged,
      );
    } on FormatException catch (e) {
      return BackupImportResult(
        success: false,
        fileName: '',
        errorMessage: e.message,
      );
    } catch (e) {
      debugPrint('Error importing .shotgun backup: $e');
      return BackupImportResult(
        success: false,
        fileName: '',
        errorMessage: 'Could not import backup: $e',
      );
    }
  }
}
