import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/models/drive_log.dart';
import 'package:shotgun/services/csv_import_export_service.dart';
import 'package:csv/csv.dart';

void main() {
  group('CSV Export & Import Format Tests', () {
    test('CSV Headers match expected specification', () {
      expect(CsvImportExportService.csvHeaders, contains('Log ID'));
      expect(CsvImportExportService.csvHeaders, contains('Drive #'));
      expect(CsvImportExportService.csvHeaders, contains('Day Minutes'));
      expect(CsvImportExportService.csvHeaders, contains('Night Minutes'));
      expect(CsvImportExportService.csvHeaders, contains('Supervisor Name'));
    });

    test('CSV serialization and deserialization produces consistent drive log', () {
      final now = DateTime.now();
      final log = DriveLog(
        logId: 'test-log-123',
        learnerId: 'learner-abc',
        driveNumber: 1,
        supervisorUid: 'sup-xyz',
        supervisorName: 'Jane Doe',
        startTime: now,
        endTime: now.add(const Duration(minutes: 45)),
        dayMinutes: 30,
        nightMinutes: 15,
        location: 'Route 9 West',
        weather: 'Rain',
        notes: 'Practiced highway merge in rain',
        verified: true,
      );

      final List<List<dynamic>> rows = [
        CsvImportExportService.csvHeaders,
        [
          log.logId,
          log.driveNumber,
          '2026-08-13',
          log.startTime.toIso8601String(),
          log.endTime.toIso8601String(),
          log.dayMinutes,
          log.nightMinutes,
          45,
          log.location,
          log.weather,
          log.notes,
          log.supervisorName,
          log.supervisorUid,
          1,
        ]
      ];

      final csvString = const ListToCsvConverter().convert(rows);
      final parsedRows = const CsvToListConverter(shouldParseNumbers: false).convert(csvString);

      expect(parsedRows.length, 2);
      expect(parsedRows[1][0].toString(), 'test-log-123');
      expect(parsedRows[1][1].toString(), '1');
      expect(parsedRows[1][5].toString(), '30');
      expect(parsedRows[1][6].toString(), '15');
      expect(parsedRows[1][8].toString(), 'Route 9 West');
      expect(parsedRows[1][9].toString(), 'Rain');
      expect(parsedRows[1][10].toString(), 'Practiced highway merge in rain');
      expect(parsedRows[1][11].toString(), 'Jane Doe');
    });
  });
}
