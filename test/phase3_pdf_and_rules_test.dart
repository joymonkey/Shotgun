import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shotgun/config/state_rules.dart';
import 'package:shotgun/models/drive_log.dart';
import 'package:shotgun/models/learner_profile.dart';
import 'package:shotgun/models/supervisor_profile.dart';
import 'package:shotgun/providers/settings_provider.dart';
import 'package:shotgun/services/pdf_export_service.dart';
import 'package:shotgun/utils/time_utils.dart';

void main() {
  group('StateRules .gov Compliance & Coaching Goals', () {
    test('Every supported US state + DC resolves to an official .gov URL', () {
      expect(supportedStates.length, equals(51));
      for (final entry in supportedStates.entries) {
        final url = entry.value.officialAgencyUrl;
        expect(url, startsWith('https://'));
        expect(url.contains('.gov'), isTrue,
            reason: '${entry.key} URL must point to an official .gov domain');
      }
    });

    test('Massachusetts points to mass.gov RMV and recommends 6+ night hours', () {
      final ma = supportedStates['MA']!;
      expect(ma.officialAgencyUrl, contains('mass.gov'));
      expect(ma.nightHoursRequired, equals(0));
      expect(ma.recommendedNightHours, equals(6));
      expect(ma.notes, contains('Driver Skills Development Program'));
    });

    test('requiresPerDriveInitials matches state log requirements', () {
      const noInitialsStates = [
        'MA',
        'NY',
        'FL',
        'GA',
        'IL',
        'ME',
        'CT',
        'NJ',
      ];
      for (final code in noInitialsStates) {
        expect(
          supportedStates[code]!.requiresPerDriveInitials,
          isFalse,
          reason: '$code should default to no per-drive initials column',
        );
      }

      const initialsStates = [
        'CA',
        'CO',
        'NH',
        'VA',
        'TX',
        'MI',
        'VT',
        'WI',
        'PA',
        'OR',
        'SC',
        'WV',
      ];
      for (final code in initialsStates) {
        expect(
          supportedStates[code]!.requiresPerDriveInitials,
          isTrue,
          reason: '$code should default to blank per-drive initials column',
        );
      }
    });

    test('SettingsProvider preserves requiresPerDriveInitials across overrides', () async {
      SharedPreferences.setMockInitialValues({});
      final provider = SettingsProvider();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(provider.activeStateRules.stateCode, equals('MA'));
      expect(provider.activeStateRules.requiresPerDriveInitials, isFalse);

      await provider.updateStateCode('VA');
      expect(provider.activeStateRules.requiresPerDriveInitials, isTrue);

      await provider.updateTargetHours(50, 12);
      expect(provider.activeStateRules.totalHoursRequired, equals(50));
      expect(provider.activeStateRules.nightHoursRequired, equals(12));
      expect(provider.activeStateRules.requiresPerDriveInitials, isTrue);
    });
  });

  group('US-Letter Printable PDF Generation', () {
    test('Table helpers omit # column and leave optional Initials column blank', () {
      final headersNoInitials = PdfExportService.buildLogTableHeaders(
        includeInitialsColumn: false,
      );
      expect(headersNoInitials, isNot(contains('#')));
      expect(headersNoInitials, isNot(contains('Initials')));
      expect(headersNoInitials.length, equals(6));

      final headersWithInitials = PdfExportService.buildLogTableHeaders(
        includeInitialsColumn: true,
      );
      expect(headersWithInitials, isNot(contains('#')));
      expect(headersWithInitials.length, equals(7));
      expect(headersWithInitials.last, equals('Initials'));

      final rows = PdfExportService.computePdfDisplayRows([
        DriveLog(
          logId: 'log-tbl-1',
          learnerId: 'learner-1',
          driveNumber: 7,
          supervisorUid: 'sup-1',
          supervisorName: 'Paul Smith',
          startTime: DateTime(2026, 7, 10, 14, 0),
          endTime: DateTime(2026, 7, 10, 15, 0),
          dayMinutes: 60,
          nightMinutes: 0,
          weather: 'clear',
          roadTypes: const ['residential'],
          location: 'Main St',
        ),
      ]).rows;

      final dataNoInitials = PdfExportService.buildLogTableData(
        rows,
        includeInitialsColumn: false,
      );
      expect(dataNoInitials.single.length, equals(6));
      expect(dataNoInitials.single.first, equals('07/10/2026'));

      final dataWithInitials = PdfExportService.buildLogTableData(
        rows,
        includeInitialsColumn: true,
      );
      expect(dataWithInitials.single.length, equals(7));
      expect(dataWithInitials.single.last, equals(''));
    });

    test('Generates valid PDF bytes for MA, VA, and explicit initials overrides', () async {
      final learner = LearnerProfile(
        learnerId: 'learner-pdf-states',
        name: 'Niamh',
        learnerCode: 'SHTG-1001',
        createdBy: 'sup-1',
        totalDayMinutes: 60,
        totalNightMinutes: 0,
        latestDriveNumber: 1,
        createdTimestamp: DateTime(2026, 6, 1),
      );
      final logs = [
        DriveLog(
          logId: 'log-s1',
          learnerId: learner.learnerId,
          driveNumber: 1,
          supervisorUid: 'sup-1',
          supervisorName: 'Paul',
          startTime: DateTime(2026, 7, 10, 14, 0),
          endTime: DateTime(2026, 7, 10, 15, 0),
          dayMinutes: 60,
          nightMinutes: 0,
        ),
      ];

      for (final (rules, override) in [
        (supportedStates['MA']!, null),
        (supportedStates['VA']!, null),
        (supportedStates['MA']!, true),
        (supportedStates['VA']!, false),
      ]) {
        final bytes = await PdfExportService.buildPdfBytes(
          learner: learner,
          logs: logs,
          stateRules: rules,
          includeInitialsColumn: override,
        );
        expect(bytes, isNotEmpty);
        expect(String.fromCharCodes(bytes.sublist(0, 5)), equals('%PDF-'));
      }
    });

    test('Generates valid PDF document bytes with road types and supervisor initials', () async {
      final learner = LearnerProfile(
        learnerId: 'learner-pdf-1',
        name: 'Niamh',
        learnerCode: 'SHTG-1001',
        createdBy: 'sup-1',
        totalDayMinutes: 90,
        totalNightMinutes: 30,
        latestDriveNumber: 2,
        createdTimestamp: DateTime(2026, 6, 1),
        permitIssueDate: DateTime(2026, 6, 15),
      );

      final supervisors = [
        SupervisorProfile(
          supervisorId: 'sup-1',
          name: 'Paul',
          initials: 'PM',
          isDefault: true,
          createdTimestamp: DateTime(2026, 6, 1),
        ),
      ];

      final logs = [
        DriveLog(
          logId: 'log-1',
          learnerId: learner.learnerId,
          driveNumber: 1,
          supervisorUid: 'sup-1',
          supervisorName: 'Paul',
          startTime: DateTime(2026, 7, 10, 14, 0),
          endTime: DateTime(2026, 7, 10, 15, 30),
          dayMinutes: 90,
          nightMinutes: 0,
          weather: 'clear',
          roadTypes: const ['residential', 'urban'],
          location: 'Route 9',
        ),
        DriveLog(
          logId: 'log-2',
          learnerId: learner.learnerId,
          driveNumber: 2,
          supervisorUid: 'sup-1',
          supervisorName: 'Paul',
          startTime: DateTime(2026, 7, 12, 20, 30),
          endTime: DateTime(2026, 7, 12, 21, 0),
          dayMinutes: 0,
          nightMinutes: 30,
          weather: 'rain_light',
          roadTypes: const ['highway'],
        ),
      ];

      final pdfBytes = await PdfExportService.buildPdfBytes(
        learner: learner,
        logs: logs,
        stateRules: supportedStates['MA'],
        supervisors: supervisors,
      );

      expect(pdfBytes, isNotEmpty);
      // Standard PDF magic header "%PDF-"
      final header = String.fromCharCodes(pdfBytes.sublist(0, 5));
      expect(header, equals('%PDF-'));

      // Verify Unicode punctuation sanitizer converts em-dashes and bullets cleanly
      expect(
        PdfExportService.sanitizePdfText('MA — Parking Lot • Mom’s Car\u202FPM'),
        equals("MA - Parking Lot | Mom's Car PM"),
      );
    });

    test('computePdfDisplayRows rounds legacy non-15m logs up and sums displayed rows', () async {
      final learner = LearnerProfile(
        learnerId: 'learner-pdf-legacy',
        name: 'Alex',
        learnerCode: 'SHTG-2002',
        createdBy: 'sup-1',
        totalDayMinutes: 23 + 45, // raw DB totals differ from rounded PDF totals
        totalNightMinutes: 5 + 30,
        latestDriveNumber: 3,
        createdTimestamp: DateTime(2026, 6, 1),
      );

      final logs = [
        DriveLog(
          logId: 'legacy-1',
          learnerId: learner.learnerId,
          driveNumber: 1,
          supervisorUid: 'sup-1',
          supervisorName: 'Mom',
          startTime: DateTime(2026, 7, 1, 14, 0),
          endTime: DateTime(2026, 7, 1, 14, 23),
          dayMinutes: 23,
          nightMinutes: 0,
        ),
        DriveLog(
          logId: 'legacy-2',
          learnerId: learner.learnerId,
          driveNumber: 2,
          supervisorUid: 'sup-1',
          supervisorName: 'Mom',
          startTime: DateTime(2026, 7, 2, 19, 40),
          endTime: DateTime(2026, 7, 2, 20, 5),
          dayMinutes: 20,
          nightMinutes: 5,
        ),
        DriveLog(
          logId: 'quarter-1',
          learnerId: learner.learnerId,
          driveNumber: 3,
          supervisorUid: 'sup-1',
          supervisorName: 'Mom',
          startTime: DateTime(2026, 7, 3, 18, 0),
          endTime: DateTime(2026, 7, 3, 19, 15),
          dayMinutes: 45,
          nightMinutes: 30,
        ),
      ];

      final summary = PdfExportService.computePdfDisplayRows(logs);
      expect(summary.rows.length, equals(3));

      // Row 1: 23m day -> 30m (1/2)
      expect(summary.rows[0].dayMinutes, equals(30));
      expect(summary.rows[0].nightMinutes, equals(0));
      expect(TimeUtils.formatQuarterHourFraction(summary.rows[0].dayMinutes), equals('1/2'));

      // Row 2: 20m day + 5m night = 25m -> 30m day / 0m night (1/2)
      expect(summary.rows[1].dayMinutes, equals(30));
      expect(summary.rows[1].nightMinutes, equals(0));
      expect(TimeUtils.formatQuarterHourFraction(summary.rows[1].dayMinutes), equals('1/2'));

      // Row 3: 45m day (3/4) + 30m night (1/2) unchanged
      expect(summary.rows[2].dayMinutes, equals(45));
      expect(summary.rows[2].nightMinutes, equals(30));
      expect(TimeUtils.formatQuarterHourFraction(summary.rows[2].dayMinutes), equals('3/4'));
      expect(TimeUtils.formatQuarterHourFraction(summary.rows[2].nightMinutes), equals('1/2'));

      // Totals match sum of displayed rounded rows (105m day = 1 3/4, 30m night = 1/2, 135m total = 2 1/4)
      expect(summary.totalDayMinutes, equals(105));
      expect(summary.totalNightMinutes, equals(30));
      expect(summary.totalMinutes, equals(135));
      expect(TimeUtils.formatQuarterHourFraction(summary.totalDayMinutes), equals('1 3/4'));
      expect(TimeUtils.formatQuarterHourFraction(summary.totalNightMinutes), equals('1/2'));
      expect(TimeUtils.formatQuarterHourFraction(summary.totalMinutes), equals('2 1/4'));

      final pdfBytes = await PdfExportService.buildPdfBytes(
        learner: learner,
        logs: logs,
        stateRules: supportedStates['MA'],
      );
      expect(pdfBytes, isNotEmpty);
      expect(String.fromCharCodes(pdfBytes.sublist(0, 5)), equals('%PDF-'));
    });
  });
}
