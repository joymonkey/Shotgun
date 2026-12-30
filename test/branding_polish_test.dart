import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shotgun/l10n/app_localizations.dart';
import 'package:shotgun/models/drive_log.dart';
import 'package:shotgun/models/learner_profile.dart';
import 'package:shotgun/models/supervisor_profile.dart';
import 'package:shotgun/providers/drive_hours_provider.dart';
import 'package:shotgun/providers/settings_provider.dart';
import 'package:shotgun/theme/app_theme.dart';
import 'package:shotgun/widgets/highway_progress_track.dart';
import 'package:shotgun/widgets/hours_goal_celebration_sheet.dart';
import 'package:shotgun/widgets/shotgun_logo.dart';

class _FakeDriveHoursProvider extends DriveHoursProvider {
  final LearnerProfile learnerData;

  _FakeDriveHoursProvider({
    required this.learnerData,
  });

  @override
  LearnerProfile? get currentLearner => learnerData;

  @override
  List<DriveLog> get logs => const [];

  @override
  List<SupervisorProfile> get supervisors => const [];

  @override
  int get totalDayMinutes => learnerData.totalDayMinutes;

  @override
  int get totalNightMinutes => learnerData.totalNightMinutes;

  @override
  int get totalMinutes =>
      learnerData.totalDayMinutes + learnerData.totalNightMinutes;
}

Widget _wrapWithL10n(Widget child, {bool disableAnimations = false}) {
  return MaterialApp(
    theme: AppTheme.darkTheme,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MutcdDiamondGlyph', () {
    testWidgets('renders with and without S-curve at 16px and 24px',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithL10n(
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              MutcdDiamondGlyph(size: 16, showSCurve: true),
              MutcdDiamondGlyph(size: 16, showSCurve: false),
              MutcdDiamondGlyph(size: 24, showSCurve: true),
              MutcdDiamondGlyph(size: 24, showSCurve: false),
            ],
          ),
        ),
      );

      expect(find.byType(MutcdDiamondGlyph), findsNWidgets(4));
      expect(tester.takeException(), isNull);
    });
  });

  group('ScrollingShotgunLogo', () {
    testWidgets('scrolls while active and pauses when inactive', (tester) async {
      await tester.pumpWidget(
        _wrapWithL10n(const ScrollingShotgunLogo(isActive: true, size: 24)),
      );

      ShotgunLogo logo = tester.widget(find.byType(ShotgunLogo));
      expect(logo.roadScroll, equals(0.0));

      await tester.pump(const Duration(milliseconds: 450));
      logo = tester.widget(find.byType(ShotgunLogo));
      final midScroll = logo.roadScroll;
      expect(midScroll, greaterThan(0.0));

      // Pause and verify scroll position stays frozen
      await tester.pumpWidget(
        _wrapWithL10n(const ScrollingShotgunLogo(isActive: false, size: 24)),
      );
      await tester.pump(const Duration(milliseconds: 450));
      logo = tester.widget(find.byType(ShotgunLogo));
      expect(logo.roadScroll, closeTo(midScroll, 0.001));
      expect(tester.takeException(), isNull);
    });

    testWidgets('honors MediaQuery.disableAnimations', (tester) async {
      await tester.pumpWidget(
        _wrapWithL10n(
          const ScrollingShotgunLogo(isActive: true, size: 24),
          disableAnimations: true,
        ),
      );

      await tester.pump(const Duration(milliseconds: 600));
      final logo = tester.widget<ShotgunLogo>(find.byType(ShotgunLogo));
      expect(logo.roadScroll, equals(0.0));
      expect(tester.takeException(), isNull);
    });
  });

  group('HighwayProgressTrack (curved S-road)', () {
    testWidgets(
        'renders across progress values, narrow/wide widths, and handles tap',
        (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        _wrapWithL10n(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 240,
                child: HighwayProgressTrack(
                  progress: 0.0,
                  vehicleId: 'sedan',
                  vehicleColorHex: '#1E8E5A',
                  onCustomizeTap: () => tapped = true,
                ),
              ),
              const SizedBox(height: 8),
              const SizedBox(
                width: 320,
                child: HighwayProgressTrack(
                  progress: 0.5,
                  vehicleId: 'suv',
                  vehicleColorHex: '#3B82F6',
                ),
              ),
              const SizedBox(height: 8),
              const SizedBox(
                width: 420,
                child: HighwayProgressTrack(
                  progress: 1.0,
                  vehicleId: 'pickup',
                  vehicleColorHex: '#F59E0B',
                  isGoalComplete: true,
                  arrivalTrigger: 1,
                ),
              ),
            ],
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 250));
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(HighwayProgressTrack), findsNWidgets(3));
      expect(find.byType(MutcdDiamondGlyph), findsNWidgets(3));
      expect(find.byType(VectorVehicleIcon), findsNWidgets(3));
      expect(find.byIcon(Icons.check), findsOneWidget);

      await tester.tap(find.byType(HighwayProgressTrack).first);
      expect(tapped, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('plays arrival animation when goal completes', (tester) async {
      Widget buildTrack({required bool complete, required int trigger}) {
        return _wrapWithL10n(
          SizedBox(
            width: 340,
            child: HighwayProgressTrack(
              progress: complete ? 1.0 : 0.9,
              vehicleId: 'hatchback',
              vehicleColorHex: '#E03131',
              isGoalComplete: complete,
              arrivalTrigger: trigger,
            ),
          ),
        );
      }

      await tester.pumpWidget(buildTrack(complete: false, trigger: 0));
      await tester.pumpWidget(buildTrack(complete: true, trigger: 1));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 1300));

      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('HoursGoalCelebrationSheet (stopwatch bezel emblem)', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('opens cleanly with stopwatch bezel emblem and honors reduced motion',
        (tester) async {
      final learner = LearnerProfile(
        learnerId: 'learner-1',
        name: 'Maya',
        learnerCode: 'SHTG-1001',
        createdBy: 'sup-1',
        totalDayMinutes: 40 * 60,
        totalNightMinutes: 6 * 60,
        latestDriveNumber: 12,
        createdTimestamp: DateTime(2026, 1, 1),
      );
      final fakeProvider = _FakeDriveHoursProvider(learnerData: learner);
      final settings = SettingsProvider();

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<DriveHoursProvider>.value(
              value: fakeProvider,
            ),
            ChangeNotifierProvider<SettingsProvider>.value(value: settings),
          ],
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: ElevatedButton(
                    onPressed: () => showHoursGoalCelebrationSheet(context),
                    child: const Text('Show Celebration'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Celebration'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      expect(find.textContaining('Maya'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pump(const Duration(milliseconds: 700));
      expect(tester.takeException(), isNull);
    });
  });

  group('Vehicle options & StopwatchAddIcon', () {
    test('vehicleOptions omits wagon and coupe and keeps 5 distinct silhouettes',
        () {
      expect(
        vehicleOptions.map((v) => v.id).toList(),
        equals(['sedan', 'hatchback', 'suv', 'pickup', 'minivan']),
      );
    });

    testWidgets('StopwatchAddIcon renders cleanly at 20px and 24px',
        (tester) async {
      await tester.pumpWidget(
        _wrapWithL10n(
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconTheme(
                data: IconThemeData(color: AppTheme.textPrimary),
                child: StopwatchAddIcon(size: 20),
              ),
              StopwatchAddIcon(size: 24, color: AppTheme.halogenAmber),
            ],
          ),
        ),
      );

      expect(find.byType(StopwatchAddIcon), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('English Add Drive labels stay aligned between Home and Logbook',
        (tester) async {
      late String homeAddLabel;
      late String logbookAddTooltip;

      await tester.pumpWidget(
        _wrapWithL10n(
          Builder(
            builder: (context) {
              final l10n = AppLocalizations.of(context)!;
              homeAddLabel = l10n.homeLogPast;
              logbookAddTooltip = l10n.logbookLogPastTooltip;
              return Text('$homeAddLabel / $logbookAddTooltip');
            },
          ),
        ),
      );

      expect(homeAddLabel, equals('Add Drive'));
      expect(logbookAddTooltip, equals('Add Drive'));
      expect(tester.takeException(), isNull);
    });
  });
}
