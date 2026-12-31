import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shotgun/providers/active_drive_provider.dart';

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
  });
}
