import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/config/app_config.dart';
import 'package:shotgun/config/state_rules.dart';
import 'package:shotgun/models/drive_log.dart';
import 'package:shotgun/models/learner_profile.dart';

void main() {
  test('AppConfig appName variable test', () {
    expect(AppConfig.shortName, isNotEmpty);
    expect(AppConfig.fullName, isNotEmpty);
    expect(AppConfig.defaultShortName, equals('Shotgun'));
    expect(AppConfig.defaultFullName, equals('Shotgun Learner Log'));
  });

  test('LearnerProfile model serialization test', () {
    final now = DateTime.now();
    final profile = LearnerProfile(
      learnerId: 'test-1',
      name: 'Alex',
      learnerCode: 'STRW-1234',
      createdBy: 'uid-1',
      totalDayMinutes: 60,
      totalNightMinutes: 30,
      latestDriveNumber: 2,
      createdTimestamp: now,
    );

    final map = profile.toMap();
    final recreated = LearnerProfile.fromMap(map);

    expect(recreated.learnerId, profile.learnerId);
    expect(recreated.name, profile.name);
    expect(recreated.totalDayMinutes, 60);
    expect(recreated.totalNightMinutes, 30);
  });

  test('DriveLog model serialization test', () {
    final now = DateTime.now();
    final log = DriveLog(
      logId: 'log-1',
      learnerId: 'test-1',
      driveNumber: 1,
      supervisorUid: 'sup-1',
      supervisorName: 'Dad',
      startTime: now,
      endTime: now.add(const Duration(minutes: 30)),
      dayMinutes: 30,
      nightMinutes: 0,
      location: 'Parking lot',
      weather: 'Sunny',
      notes: 'First time driving',
      verified: true,
    );

    final map = log.toMap();
    final recreated = DriveLog.fromMap(map);

    expect(recreated.logId, log.logId);
    expect(recreated.driveNumber, 1);
    expect(recreated.dayMinutes, 30);
    expect(recreated.weather, 'Sunny');
  });

  test('StateRules configuration test for states with and without night/weather hours', () {
    final maRules = supportedStates['MA'];
    final caRules = supportedStates['CA'];
    final akRules = supportedStates['AK'];
    final arRules = supportedStates['AR'];

    expect(maRules, isNotNull);
    expect(maRules!.nightHoursRequired, equals(0));
    expect(maRules.totalHoursRequired, equals(40));

    expect(caRules, isNotNull);
    expect(caRules!.nightHoursRequired, equals(10));
    expect(caRules.totalHoursRequired, equals(50));

    expect(akRules, isNotNull);
    expect(akRules!.hasWeatherRequirement, isTrue);

    expect(arRules, isNotNull);
    expect(arRules!.totalHoursRequired, equals(0));
  });
}
