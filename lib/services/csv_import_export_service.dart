import 'dart:io';
import 'package:flutter/material.dart';
import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';
import '../data/database_helper.dart';
import '../data/curriculum_data.dart';
import '../models/drive_log.dart';
import '../models/learner_profile.dart';
import '../config/app_config.dart';

class ImportResult {
  final int totalCount;
  final String fileName;
  final String? errorMessage;
  final bool success;

  ImportResult({
    required this.totalCount,
    required this.fileName,
    this.errorMessage,
    required this.success,
  });
}

class CsvImportExportService {
  static const List<String> csvHeaders = [
    'Log ID',
    'Drive #',
    'Date',
    'Start Time',
    'End Time',
    'Day Minutes',
    'Night Minutes',
    'Total Minutes',
    'Location',
    'Road Types',
    'Weather',
    'Notes',
    'Supervisor Name',
    'Supervisor UID',
    'Verified',
    'Skills Practiced',
  ];

  /// Exports driving logs to a CSV file and opens the native share sheet
  static Future<bool> exportAndShareLogs({
    required LearnerProfile learner,
    required List<DriveLog> logs,
    Rect? sharePositionOrigin,
  }) async {
    try {
      final sortedLogs = List<DriveLog>.from(logs)
        ..sort((a, b) => a.startTime.compareTo(b.startTime));

      final List<List<dynamic>> rows = [csvHeaders];

      for (final log in sortedLogs) {
        final dateStr = DateFormat('yyyy-MM-dd').format(log.startTime);
        final startIso = log.startTime.toIso8601String();
        final endIso = log.endTime.toIso8601String();
        final totalMins = log.dayMinutes + log.nightMinutes;

        // Fetch evaluations for this drive
        final evals = await DatabaseHelper().getEvaluationsForDrive(log.logId);
        final skillsSummary = evals.map((e) {
          final task = CurriculumData.getTaskById(e.taskId);
          final name = task?.title ?? e.taskId;
          return '$name (L${e.rating})';
        }).join('; ');

        rows.add([
          log.logId,
          log.driveNumber,
          dateStr,
          startIso,
          endIso,
          log.dayMinutes,
          log.nightMinutes,
          totalMins,
          log.location,
          log.roadTypes.join('; '),
          log.weather,
          log.notes,
          log.supervisorName,
          log.supervisorUid,
          log.verified ? 1 : 0,
          skillsSummary,
        ]);
      }

      final csvContent = const ListToCsvConverter().convert(rows);

      final tempDir = await getTemporaryDirectory();
      final sanitizedName = learner.name.trim().replaceAll(RegExp(r'[^\w\s-]'), '').replaceAll(' ', '_');
      final fileName = '${sanitizedName}_Driving_Logs_${DateFormat('yyyyMMdd').format(DateTime.now())}.csv';
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsString(csvContent);

      final shareResult = await Share.shareXFiles(
        [XFile(file.path, mimeType: 'text/csv', name: fileName)],
        text: '${AppConfig.appName} Driving Logs for ${learner.name}',
        subject: '${learner.name} Driving Logs (CSV)',
        sharePositionOrigin: sharePositionOrigin,
      );

      return shareResult.status != ShareResultStatus.dismissed;
    } catch (e) {
      debugPrint('Error exporting and sharing CSV: $e');
      return false;
    }
  }

  /// Picks a CSV file and imports drive logs for the specified learner profile.
  static Future<ImportResult> importLogsFromCsv({
    required String learnerId,
    String? defaultSupervisorUid,
    String? defaultSupervisorName,
  }) async {
    try {
      final pickerResult = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (pickerResult == null || pickerResult.files.isEmpty) {
        return ImportResult(
          totalCount: 0,
          fileName: '',
          success: false,
          errorMessage: 'No file selected.',
        );
      }

      final pickedFile = pickerResult.files.first;
      String csvRaw = '';

      if (pickedFile.bytes != null) {
        csvRaw = String.fromCharCodes(pickedFile.bytes!);
      } else if (pickedFile.path != null) {
        csvRaw = await File(pickedFile.path!).readAsString();
      }

      if (csvRaw.trim().isEmpty) {
        return ImportResult(
          totalCount: 0,
          fileName: pickedFile.name,
          success: false,
          errorMessage: 'The selected CSV file is empty.',
        );
      }

      final List<List<dynamic>> rows = const CsvToListConverter(
        shouldParseNumbers: false,
      ).convert(csvRaw);

      if (rows.isEmpty) {
        return ImportResult(
          totalCount: 0,
          fileName: pickedFile.name,
          success: false,
          errorMessage: 'No data rows found in CSV.',
        );
      }

      final headerRow = rows.first.map((e) => e.toString().trim().toLowerCase()).toList();
      
      final logIdIdx = _findColumnIndex(headerRow, ['log id', 'logid', 'id']);
      final driveNumIdx = _findColumnIndex(headerRow, ['drive #', 'drive number', 'drivenumber']);
      final dateIdx = _findColumnIndex(headerRow, ['date']);
      final startIdx = _findColumnIndex(headerRow, ['start time', 'starttime', 'start']);
      final endIdx = _findColumnIndex(headerRow, ['end time', 'endtime', 'end']);
      final dayMinIdx = _findColumnIndex(headerRow, ['day minutes', 'dayminutes', 'day (m)', 'day']);
      final nightMinIdx = _findColumnIndex(headerRow, ['night minutes', 'nightminutes', 'night (m)', 'night']);
      final locIdx = _findColumnIndex(headerRow, ['location', 'route']);
      final roadTypesIdx = _findColumnIndex(headerRow, ['road types', 'roadtypes', 'roads']);
      final weatherIdx = _findColumnIndex(headerRow, ['weather', 'conditions']);
      final notesIdx = _findColumnIndex(headerRow, ['notes', 'comments']);
      final supNameIdx = _findColumnIndex(headerRow, ['supervisor name', 'supervisor', 'supervisorname']);
      final supUidIdx = _findColumnIndex(headerRow, ['supervisor uid', 'supervisoruid']);
      final verifiedIdx = _findColumnIndex(headerRow, ['verified']);

      final List<DriveLog> parsedLogs = [];

      for (int i = 1; i < rows.length; i++) {
        final row = rows[i];
        if (row.isEmpty || row.every((c) => c.toString().trim().isEmpty)) continue;

        String logId = _safeGet(row, logIdIdx);
        if (logId.isEmpty) {
          logId = const Uuid().v4();
        }

        final driveNumStr = _safeGet(row, driveNumIdx);
        final driveNumber = int.tryParse(driveNumStr) ?? (parsedLogs.length + 1);

        final startStr = _safeGet(row, startIdx);
        final endStr = _safeGet(row, endIdx);
        final dateStr = _safeGet(row, dateIdx);

        DateTime startTime;
        DateTime endTime;

        try {
          if (startStr.isNotEmpty && DateTime.tryParse(startStr) != null) {
            startTime = DateTime.parse(startStr);
          } else if (dateStr.isNotEmpty) {
            startTime = DateTime.tryParse(dateStr) ?? DateTime.now();
          } else {
            startTime = DateTime.now();
          }
        } catch (_) {
          startTime = DateTime.now();
        }

        try {
          if (endStr.isNotEmpty && DateTime.tryParse(endStr) != null) {
            endTime = DateTime.parse(endStr);
          } else {
            endTime = startTime.add(const Duration(minutes: 30));
          }
        } catch (_) {
          endTime = startTime.add(const Duration(minutes: 30));
        }

        final dayMins = int.tryParse(_safeGet(row, dayMinIdx)) ?? 0;
        final nightMins = int.tryParse(_safeGet(row, nightMinIdx)) ?? 0;
        final location = _safeGet(row, locIdx);
        final roadTypesRaw = _safeGet(row, roadTypesIdx);
        final roadTypes = roadTypesRaw.isEmpty
            ? const <String>[]
            : roadTypesRaw
                .split(RegExp(r'[;,]'))
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList();
        final weather = _safeGet(row, weatherIdx);
        final notes = _safeGet(row, notesIdx);
        final supervisorName = _safeGet(row, supNameIdx).isNotEmpty
            ? _safeGet(row, supNameIdx)
            : (defaultSupervisorName ?? 'Supervisor');
        final supervisorUid = _safeGet(row, supUidIdx).isNotEmpty
            ? _safeGet(row, supUidIdx)
            : (defaultSupervisorUid ?? 'imported_uid');
        final verifiedStr = _safeGet(row, verifiedIdx);
        final verified = verifiedStr.isEmpty || verifiedStr == '1' || verifiedStr.toLowerCase() == 'true';

        parsedLogs.add(
          DriveLog(
            logId: logId,
            learnerId: learnerId,
            driveNumber: driveNumber,
            supervisorUid: supervisorUid,
            supervisorName: supervisorName,
            startTime: startTime,
            endTime: endTime,
            dayMinutes: dayMins,
            nightMinutes: nightMins,
            location: location,
            roadTypes: roadTypes,
            weather: weather,
            notes: notes,
            verified: verified,
          ),
        );
      }

      if (parsedLogs.isEmpty) {
        return ImportResult(
          totalCount: 0,
          fileName: pickedFile.name,
          success: false,
          errorMessage: 'No valid drive records could be parsed from the CSV.',
        );
      }

      await DatabaseHelper().upsertDriveLogs(learnerId, parsedLogs);

      return ImportResult(
        totalCount: parsedLogs.length,
        fileName: pickedFile.name,
        success: true,
      );
    } catch (e) {
      debugPrint('Error importing CSV: $e');
      return ImportResult(
        totalCount: 0,
        fileName: '',
        success: false,
        errorMessage: 'Import failed: $e',
      );
    }
  }

  static int _findColumnIndex(List<String> headerRow, List<String> possibleNames) {
    for (int i = 0; i < headerRow.length; i++) {
      final col = headerRow[i];
      if (possibleNames.contains(col)) {
        return i;
      }
    }
    return -1;
  }

  static String _safeGet(List<dynamic> row, int index) {
    if (index >= 0 && index < row.length) {
      return row[index].toString().trim();
    }
    return '';
  }
}
