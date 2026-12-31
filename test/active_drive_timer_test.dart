import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shotgun/providers/active_drive_provider.dart';
import 'package:shotgun/services/active_drive_notification_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ActiveDriveProvider Wall-Clock Persistence & Recovery', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('Computes elapsed time from wall-clock startTime and survives app restart', () async {
      final backdatedStart = DateTime.now().subtract(const Duration(minutes: 42, seconds: 15));
      final provider1 = ActiveDriveProvider();
      await provider1.restoreActiveDrive();

      await provider1.startTracking(
        learnerId: 'learner-1',
        customStartTime: backdatedStart,
      );

      expect(provider1.isTracking, isTrue);
      expect(provider1.elapsedSeconds, greaterThanOrEqualTo(42 * 60 + 14));
      provider1.dispose();

      // Simulate OS killing the app and relaunching a fresh provider instance
      final provider2 = ActiveDriveProvider();
      await provider2.restoreActiveDrive();

      expect(provider2.isTracking, isTrue);
      expect(provider2.activeLearnerId, equals('learner-1'));
      expect(provider2.elapsedSeconds, greaterThanOrEqualTo(42 * 60 + 14));

      final result = await provider2.stopTracking();
      expect(result, isNotNull);
      expect(result!.durationMinutes, equals(42));
      expect(provider2.isTracking, isFalse);
      provider2.dispose();
    });

    test('Pause freezes elapsed seconds and discard clears persisted state', () async {
      final backdatedStart = DateTime.now().subtract(const Duration(minutes: 10));
      final provider = ActiveDriveProvider();
      await provider.startTracking(
        learnerId: 'learner-1',
        customStartTime: backdatedStart,
      );

      await provider.pauseTracking();
      expect(provider.isPaused, isTrue);
      final frozenSeconds = provider.elapsedSeconds;

      // Recreate while paused — should remain paused at the frozen elapsed time
      final restored = ActiveDriveProvider();
      await restored.restoreActiveDrive();
      expect(restored.isTracking, isTrue);
      expect(restored.isPaused, isTrue);
      expect((restored.elapsedSeconds - frozenSeconds).abs(), lessThanOrEqualTo(1));

      await restored.discardTracking();
      expect(restored.isTracking, isFalse);

      final afterDiscard = ActiveDriveProvider();
      await afterDiscard.restoreActiveDrive();
      expect(afterDiscard.isTracking, isFalse);

      provider.dispose();
      restored.dispose();
      afterDiscard.dispose();
    });

    test('snapshotCurrentDrive preserves tracking across pause and resume until stopTracking', () async {
      final backdatedStart = DateTime.now().subtract(const Duration(minutes: 15));
      final provider = ActiveDriveProvider();
      await provider.startTracking(
        learnerId: 'learner-1',
        customStartTime: backdatedStart,
      );

      await provider.pauseTracking();
      final snapshot = provider.snapshotCurrentDrive();
      expect(snapshot, isNotNull);
      expect(snapshot!.durationMinutes, equals(15));
      expect(provider.isTracking, isTrue);
      expect(provider.isPaused, isTrue);

      // Persisted state should still be intact if user navigates back or app restarts
      final restored = ActiveDriveProvider();
      await restored.restoreActiveDrive();
      expect(restored.isTracking, isTrue);
      expect(restored.isPaused, isTrue);
      expect(restored.activeLearnerId, equals('learner-1'));

      // Resuming continues the same drive seamlessly
      await provider.resumeTracking();
      expect(provider.isTracking, isTrue);
      expect(provider.isPaused, isFalse);

      // Only stopTracking clears the active drive
      final finalResult = await provider.stopTracking();
      expect(finalResult, isNotNull);
      expect(provider.isTracking, isFalse);

      provider.dispose();
      restored.dispose();
    });

    test('snapshotCurrentDrive leaves unpaused drive running and advances elapsed time', () async {
      final backdatedStart = DateTime.now().subtract(const Duration(minutes: 5));
      final provider = ActiveDriveProvider();
      await provider.startTracking(
        learnerId: 'learner-1',
        customStartTime: backdatedStart,
      );

      final snap1 = provider.snapshotCurrentDrive();
      expect(snap1, isNotNull);
      expect(provider.isTracking, isTrue);
      expect(provider.isPaused, isFalse);

      await Future<void>.delayed(const Duration(milliseconds: 1100));
      expect(provider.elapsedSeconds, greaterThan(snap1!.elapsedSeconds));
      expect(provider.isTracking, isTrue);
      expect(provider.isPaused, isFalse);

      await provider.stopTracking();
      expect(provider.isTracking, isFalse);
      provider.dispose();
    });

    test('effectiveStartEpochMs is null when idle and shifts by accumulated pause duration', () async {
      final start = DateTime.now().subtract(const Duration(minutes: 10));
      final provider = ActiveDriveProvider();
      await provider.restoreActiveDrive();

      expect(provider.effectiveStartEpochMs, isNull);

      await provider.startTracking(
        learnerId: 'learner-1',
        customStartTime: start,
      );
      final initialEffective = provider.effectiveStartEpochMs!;
      expect(initialEffective, equals(start.millisecondsSinceEpoch));

      await provider.pauseTracking();
      await Future<void>.delayed(const Duration(milliseconds: 250));
      await provider.resumeTracking();

      final shiftedEffective = provider.effectiveStartEpochMs!;
      expect(shiftedEffective, greaterThanOrEqualTo(initialEffective + 200));

      await provider.stopTracking();
      expect(provider.effectiveStartEpochMs, isNull);
      provider.dispose();
    });
  });

  group('ActiveDriveNotificationService', () {
    const channel = MethodChannel('com.joymonkey.shotgun/active_drive_notification');
    late List<MethodCall> calls;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      ActiveDriveNotificationService.resetForTesting();
      calls = [];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        if (call.method == 'requestPermissionIfNeeded') {
          return false;
        }
        if (call.method == 'consumePendingOpenActiveDrive') {
          return true;
        }
        return null;
      });
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      ActiveDriveNotificationService.resetForTesting();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    test('syncState sends transitions and deduplicates identical running ticks on Android', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;

      Future<void> sync({
        required bool isTracking,
        required bool isPaused,
        required int? effectiveStartEpochMs,
        String pausedBody = 'Paused at 01:00 — tap to return to Shotgun',
      }) {
        return ActiveDriveNotificationService.syncState(
          isTracking: isTracking,
          isPaused: isPaused,
          effectiveStartEpochMs: effectiveStartEpochMs,
          channelName: 'Active Drive Timer',
          channelDescription: 'Desc',
          runningTitle: 'Active Drive',
          runningBody: 'Running — tap to return to Shotgun',
          pausedTitle: 'Drive Paused',
          pausedBody: pausedBody,
        );
      }

      // Idle repeated calls send once
      await sync(isTracking: false, isPaused: false, effectiveStartEpochMs: null);
      await sync(isTracking: false, isPaused: false, effectiveStartEpochMs: null);
      expect(calls.length, equals(1));
      expect(calls.first.method, equals('syncState'));
      expect((calls.first.arguments as Map)['isTracking'], isFalse);

      // Start running, then repeat (simulating 1-second UI rebuilds)
      await sync(isTracking: true, isPaused: false, effectiveStartEpochMs: 100000);
      await sync(isTracking: true, isPaused: false, effectiveStartEpochMs: 100000);
      await sync(isTracking: true, isPaused: false, effectiveStartEpochMs: 100000);
      expect(calls.length, equals(2));
      final runningArgs = calls[1].arguments as Map;
      expect(runningArgs['isTracking'], isTrue);
      expect(runningArgs['isPaused'], isFalse);
      expect(runningArgs['effectiveStartEpochMs'], equals(100000));

      // Pause sends updated state once
      await sync(isTracking: true, isPaused: true, effectiveStartEpochMs: 100000);
      await sync(isTracking: true, isPaused: true, effectiveStartEpochMs: 100000);
      expect(calls.length, equals(3));
      expect((calls[2].arguments as Map)['isPaused'], isTrue);

      // Resume with shifted effective start sends once
      await sync(isTracking: true, isPaused: false, effectiveStartEpochMs: 105000);
      expect(calls.length, equals(4));
      expect((calls[3].arguments as Map)['effectiveStartEpochMs'], equals(105000));

      // Stop returns to idle once
      await sync(isTracking: false, isPaused: false, effectiveStartEpochMs: null);
      await sync(isTracking: false, isPaused: false, effectiveStartEpochMs: null);
      expect(calls.length, equals(5));
      expect((calls[4].arguments as Map)['isTracking'], isFalse);
    });

    test('syncState and permission prompt are no-ops on non-Android platforms', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

      await ActiveDriveNotificationService.syncState(
        isTracking: true,
        isPaused: false,
        effectiveStartEpochMs: 100000,
        channelName: 'Active Drive Timer',
        channelDescription: 'Desc',
        runningTitle: 'Active Drive',
        runningBody: 'Running',
        pausedTitle: 'Drive Paused',
        pausedBody: 'Paused',
      );
      final granted =
          await ActiveDriveNotificationService.requestPermissionOnceIfNeeded();

      expect(granted, isFalse);
      expect(calls, isEmpty);
    });

    test('requestPermissionOnceIfNeeded only prompts once even when declined', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;

      final first =
          await ActiveDriveNotificationService.requestPermissionOnceIfNeeded();
      final second =
          await ActiveDriveNotificationService.requestPermissionOnceIfNeeded();

      expect(first, isFalse);
      expect(second, isFalse);
      expect(calls.where((c) => c.method == 'requestPermissionIfNeeded').length,
          equals(1));
    });

    test('isSessionScreenVisible ref-counts nested session routes', () {
      expect(ActiveDriveNotificationService.isSessionScreenVisible, isFalse);

      ActiveDriveNotificationService.markSessionScreenVisible();
      expect(ActiveDriveNotificationService.isSessionScreenVisible, isTrue);

      ActiveDriveNotificationService.markSessionScreenVisible();
      expect(ActiveDriveNotificationService.isSessionScreenVisible, isTrue);

      ActiveDriveNotificationService.markSessionScreenHidden();
      expect(ActiveDriveNotificationService.isSessionScreenVisible, isTrue);

      ActiveDriveNotificationService.markSessionScreenHidden();
      expect(ActiveDriveNotificationService.isSessionScreenVisible, isFalse);

      // Extra hidden calls stay clamped at 0
      ActiveDriveNotificationService.markSessionScreenHidden();
      expect(ActiveDriveNotificationService.isSessionScreenVisible, isFalse);
    });
  });
}
