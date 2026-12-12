import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/models/curriculum.dart';
import 'package:shotgun/models/drive_log.dart';
import 'package:shotgun/models/learner_profile.dart';
import 'package:shotgun/models/supervisor_profile.dart';
import 'package:shotgun/services/shotgun_backup_service.dart';
import 'package:shotgun/utils/time_utils.dart';

void main() {
  group('TimeUtils Day/Night Automatic Splitting', () {
    const nightStart = TimeOfDay(hour: 20, minute: 0); // 8:00 PM
    const nightEnd = TimeOfDay(hour: 6, minute: 0); // 6:00 AM

    test('Splits dusk-crossing drive accurately (7:30 PM to 8:30 PM)', () {
      final split = TimeUtils.splitDayNightMinutes(
        startTime: DateTime(2026, 10, 15, 19, 30),
        endTime: DateTime(2026, 10, 15, 20, 30),
        nightStart: nightStart,
        nightEnd: nightEnd,
      );
      expect(split.dayMinutes, equals(30));
      expect(split.nightMinutes, equals(30));
    });

    test('Splits dawn-crossing drive accurately (5:30 AM to 6:30 AM)', () {
      final split = TimeUtils.splitDayNightMinutes(
        startTime: DateTime(2026, 10, 15, 5, 30),
        endTime: DateTime(2026, 10, 15, 6, 30),
        nightStart: nightStart,
        nightEnd: nightEnd,
      );
      expect(split.nightMinutes, equals(30));
      expect(split.dayMinutes, equals(30));
    });

    test('Handles midnight wrap-around night drive (11:30 PM to 12:30 AM)', () {
      final split = TimeUtils.splitDayNightMinutes(
        startTime: DateTime(2026, 10, 15, 23, 30),
        endTime: DateTime(2026, 10, 16, 0, 30),
        nightStart: nightStart,
        nightEnd: nightEnd,
      );
      expect(split.dayMinutes, equals(0));
      expect(split.nightMinutes, equals(60));
    });

    test('Scales proportionally when pause time reduces activeTotalMinutes', () {
      // Wall clock: 60 mins (30 day + 30 night), paused 20 mins -> 40 active mins (20/20)
      final split = TimeUtils.splitDayNightMinutes(
        startTime: DateTime(2026, 10, 15, 19, 30),
        endTime: DateTime(2026, 10, 15, 20, 30),
        nightStart: nightStart,
        nightEnd: nightEnd,
        activeTotalMinutes: 40,
      );
      expect(split.dayMinutes, equals(20));
      expect(split.nightMinutes, equals(20));
      expect(split.totalMinutes, equals(40));
    });
  });

  group('SQLite v4 Models & .shotgun Backup Round-Trip', () {
    test('SupervisorProfile generates clean fallback initials', () {
      final singleWord = SupervisorProfile(
        supervisorId: 'sup-1',
        name: 'Mom',
        createdTimestamp: DateTime(2026, 1, 1),
      );
      final fullName = SupervisorProfile(
        supervisorId: 'sup-2',
        name: 'Paul Smith',
        createdTimestamp: DateTime(2026, 1, 1),
      );
      expect(singleWord.displayInitials, equals('MO'));
      expect(fullName.displayInitials, equals('PS'));
    });

    test('ShotgunBackupService encodes and parses drives, roadTypes, evals, and badges', () {
      final learner = LearnerProfile(
        learnerId: 'learner-1',
        name: 'Alex',
        learnerCode: 'SHTG-4321',
        createdBy: 'sup-1',
        createdTimestamp: DateTime(2026, 5, 1),
        permitIssueDate: DateTime(2026, 6, 15),
        vehicleIconId: 'hatchback',
        vehicleColorHex: '#F59E0B',
      );

      final log = DriveLog(
        logId: 'log-uuid-1',
        learnerId: learner.learnerId,
        driveNumber: 1,
        supervisorUid: 'sup-1',
        supervisorName: 'Dad',
        startTime: DateTime(2026, 10, 15, 19, 30),
        endTime: DateTime(2026, 10, 15, 20, 30),
        dayMinutes: 30,
        nightMinutes: 30,
        weather: 'rain_light',
        location: 'Route 9',
        roadTypes: const ['residential', 'highway'],
        notes: 'Great merging practice',
      );

      final eval = TaskEvaluation(
        evaluationId: 'eval-uuid-1',
        logId: log.logId,
        learnerId: learner.learnerId,
        taskId: 'task_1_1_1',
        rating: 3,
        timestamp: DateTime(2026, 10, 15, 20, 30),
      );

      final badge = LearnerBadge(
        badgeId: 'badge_phase_1',
        learnerId: learner.learnerId,
        phaseId: 'phase_1',
        badgeName: 'Cockpit Master',
        earnedTimestamp: DateTime(2026, 10, 15, 20, 30),
      );

      final jsonStr = ShotgunBackupService.encodeBackupJson(
        learner: learner,
        logs: [log],
        evaluations: [eval],
        badges: [badge],
      );

      final parsed = ShotgunBackupService.parseBackupJson(jsonStr);
      expect(parsed.learnerName, equals('Alex'));
      expect(parsed.driveLogs.length, equals(1));
      expect(parsed.driveLogs.first.logId, equals('log-uuid-1'));
      expect(parsed.driveLogs.first.roadTypes, equals(['residential', 'highway']));
      expect(parsed.evaluations.length, equals(1));
      expect(parsed.evaluations.first.rating, equals(3));
      expect(parsed.badges.length, equals(1));
      expect(parsed.badges.first.badgeName, equals('Cockpit Master'));
    });

    test('ShotgunBackupService rejects non-Shotgun JSON files', () {
      expect(
        () => ShotgunBackupService.parseBackupJson('{"format":"other_app"}'),
        throwsFormatException,
      );
    });
  });
}
