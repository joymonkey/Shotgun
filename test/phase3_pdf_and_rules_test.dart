import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/config/state_rules.dart';
import 'package:shotgun/models/drive_log.dart';
import 'package:shotgun/models/learner_profile.dart';
import 'package:shotgun/models/supervisor_profile.dart';
import 'package:shotgun/services/pdf_export_service.dart';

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
  });

  group('US-Letter Printable PDF Generation', () {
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
  });
}
