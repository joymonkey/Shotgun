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

  group('TimeUtils Quarter-Hour Rounding & Formatting', () {
    const nightStart = TimeOfDay(hour: 20, minute: 0);
    const nightEnd = TimeOfDay(hour: 6, minute: 0);

    test('roundUpToQuarterHourMinutes handles exact, partial, and zero values', () {
      expect(TimeUtils.roundUpToQuarterHourMinutes(0), equals(0));
      expect(
        TimeUtils.roundUpToQuarterHourMinutes(0, minimumQuarter: true),
        equals(15),
      );
      expect(TimeUtils.roundUpToQuarterHourMinutes(1), equals(15));
      expect(TimeUtils.roundUpToQuarterHourMinutes(15), equals(15));
      expect(TimeUtils.roundUpToQuarterHourMinutes(16), equals(30));
      expect(TimeUtils.roundUpToQuarterHourMinutes(30), equals(30));
      expect(TimeUtils.roundUpToQuarterHourMinutes(31), equals(45));
      expect(TimeUtils.roundUpToQuarterHourMinutes(60), equals(60));
      expect(TimeUtils.roundUpToQuarterHourMinutes(72), equals(75));
    });

    test('splitDayNightQuarterHours rounds total first and allocates quarters proportionally', () {
      // 7:40 PM - 8:05 PM (20m day + 5m night = 25m -> 30m total -> 30m day / 0m night)
      final duskSmall = TimeUtils.splitDayNightQuarterHours(
        startTime: DateTime(2026, 10, 15, 19, 40),
        endTime: DateTime(2026, 10, 15, 20, 5),
        nightStart: nightStart,
        nightEnd: nightEnd,
        actualMinutes: 25,
      );
      expect(duskSmall.dayMinutes, equals(30));
      expect(duskSmall.nightMinutes, equals(0));

      // 7:45 PM - 8:10 PM (15m day + 10m night = 25m -> 30m total -> 15m day / 15m night)
      final duskBalanced = TimeUtils.splitDayNightQuarterHours(
        startTime: DateTime(2026, 10, 15, 19, 45),
        endTime: DateTime(2026, 10, 15, 20, 10),
        nightStart: nightStart,
        nightEnd: nightEnd,
        actualMinutes: 25,
      );
      expect(duskBalanced.dayMinutes, equals(15));
      expect(duskBalanced.nightMinutes, equals(15));

      // Dawn crossing: 5:30 AM - 6:10 AM (30m night + 10m day = 40m -> 45m -> 30m night / 15m day)
      final dawn = TimeUtils.splitDayNightQuarterHours(
        startTime: DateTime(2026, 10, 15, 5, 30),
        endTime: DateTime(2026, 10, 15, 6, 10),
        nightStart: nightStart,
        nightEnd: nightEnd,
        actualMinutes: 40,
      );
      expect(dawn.dayMinutes, equals(15));
      expect(dawn.nightMinutes, equals(30));

      // Midnight wrap-around: 11:50 PM - 12:12 AM (22m night -> 30m night)
      final midnight = TimeUtils.splitDayNightQuarterHours(
        startTime: DateTime(2026, 10, 15, 23, 50),
        endTime: DateTime(2026, 10, 16, 0, 12),
        nightStart: nightStart,
        nightEnd: nightEnd,
        actualMinutes: 22,
      );
      expect(midnight.dayMinutes, equals(0));
      expect(midnight.nightMinutes, equals(30));

      // Sub-minute logged drive rounds up to 15m in the active period
      final subMinuteDay = TimeUtils.splitDayNightQuarterHours(
        startTime: DateTime(2026, 10, 15, 14, 0),
        endTime: DateTime(2026, 10, 15, 14, 0, 20),
        nightStart: nightStart,
        nightEnd: nightEnd,
        actualMinutes: 0,
        minimumQuarter: true,
      );
      expect(subMinuteDay.dayMinutes, equals(15));
      expect(subMinuteDay.nightMinutes, equals(0));

      final subMinuteNight = TimeUtils.splitDayNightQuarterHours(
        startTime: DateTime(2026, 10, 15, 21, 0),
        endTime: DateTime(2026, 10, 15, 21, 0, 20),
        nightStart: nightStart,
        nightEnd: nightEnd,
        actualMinutes: 0,
        minimumQuarter: true,
      );
      expect(subMinuteNight.dayMinutes, equals(0));
      expect(subMinuteNight.nightMinutes, equals(15));
    });

    test('roundLegacySplitToQuarterHours preserves 15m splits and rounds legacy splits up', () {
      final exact = TimeUtils.roundLegacySplitToQuarterHours(
        dayMinutes: 45,
        nightMinutes: 15,
      );
      expect(exact.dayMinutes, equals(45));
      expect(exact.nightMinutes, equals(15));

      final legacySingle = TimeUtils.roundLegacySplitToQuarterHours(
        dayMinutes: 23,
        nightMinutes: 0,
      );
      expect(legacySingle.dayMinutes, equals(30));
      expect(legacySingle.nightMinutes, equals(0));

      final legacySplit = TimeUtils.roundLegacySplitToQuarterHours(
        dayMinutes: 20,
        nightMinutes: 5,
      );
      expect(legacySplit.dayMinutes, equals(30));
      expect(legacySplit.nightMinutes, equals(0));

      final zero = TimeUtils.roundLegacySplitToQuarterHours(
        dayMinutes: 0,
        nightMinutes: 0,
      );
      expect(zero.dayMinutes, equals(0));
      expect(zero.nightMinutes, equals(0));
    });

    test('formatDecimalHours, formatDuration, and formatQuarterHourFraction produce expected strings', () {
      expect(TimeUtils.formatDecimalHours(0), equals('0'));
      expect(TimeUtils.formatDecimalHours(15), equals('0.25'));
      expect(TimeUtils.formatDecimalHours(30), equals('0.5'));
      expect(TimeUtils.formatDecimalHours(45), equals('0.75'));
      expect(TimeUtils.formatDecimalHours(60), equals('1'));
      expect(TimeUtils.formatDecimalHours(75), equals('1.25'));
      expect(TimeUtils.formatDecimalHours(23), equals('0.38'));

      expect(TimeUtils.formatDuration(0), equals('0h'));
      expect(TimeUtils.formatDuration(15), equals('0.25h'));
      expect(TimeUtils.formatDuration(45), equals('0.75h'));
      expect(TimeUtils.formatDuration(75), equals('1.25h'));

      expect(TimeUtils.formatHoursNumber(-0.0), equals('0'));
      expect(TimeUtils.formatHoursNumber(2.50), equals('2.5'));

      expect(TimeUtils.formatQuarterHourFraction(0), equals('0'));
      expect(TimeUtils.formatQuarterHourFraction(15), equals('1/4'));
      expect(TimeUtils.formatQuarterHourFraction(30), equals('1/2'));
      expect(TimeUtils.formatQuarterHourFraction(45), equals('3/4'));
      expect(TimeUtils.formatQuarterHourFraction(60), equals('1'));
      expect(TimeUtils.formatQuarterHourFraction(75), equals('1 1/4'));
      expect(TimeUtils.formatQuarterHourFraction(90), equals('1 1/2'));
      expect(TimeUtils.formatQuarterHourFraction(105), equals('1 3/4'));
      expect(TimeUtils.formatQuarterHourFraction(120), equals('2'));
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
