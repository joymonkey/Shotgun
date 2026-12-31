import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:shotgun/data/database_helper.dart';
import 'package:shotgun/l10n/app_localizations.dart';
import 'package:shotgun/models/drive_log.dart';
import 'package:shotgun/providers/active_drive_provider.dart';
import 'package:shotgun/providers/curriculum_provider.dart';
import 'package:shotgun/providers/drive_hours_provider.dart';
import 'package:shotgun/providers/settings_provider.dart';
import 'package:shotgun/screens/drive_summary_screen.dart';
import 'package:shotgun/screens/manual_add_log_screen.dart';
import 'package:shotgun/theme/app_theme.dart';
import 'package:shotgun/widgets/quarter_hour_duration_picker.dart';

class _EmptyDatabase extends Fake implements Database {
  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) async =>
      const [];

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async =>
      const [];
}

Widget _wrapWithApp(Widget child) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ChangeNotifierProvider(create: (_) => DriveHoursProvider()),
      ChangeNotifierProvider(create: (_) => ActiveDriveProvider()),
      ChangeNotifierProvider(create: (_) => CurriculumProvider()),
    ],
    child: MaterialApp(
      theme: AppTheme.darkTheme,
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: child,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    DatabaseHelper.setDatabaseForTesting(_EmptyDatabase());
  });

  tearDownAll(() {
    DatabaseHelper.setDatabaseForTesting(null);
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('QuarterHourDurationPicker Widget', () {
    testWidgets('Steps day and night hours in 0.25 hr increments and clamps at 0', (tester) async {
      int day = 0;
      int night = 15;

      await tester.pumpWidget(
        _wrapWithApp(
          StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                body: SingleChildScrollView(
                  child: QuarterHourDurationPicker(
                    dayMinutes: day,
                    nightMinutes: night,
                    actualMinutes: 22,
                    onChanged: (d, n) => setState(() {
                      day = d;
                      night = n;
                    }),
                  ),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Actual drive: 22 min'), findsOneWidget);
      expect(find.text('Logged: 0.25 hrs'), findsOneWidget);
      expect(find.byType(ChoiceChip), findsNothing);

      // Day decrement at 0 should stay at 0
      await tester.tap(find.byKey(const Key('day_decrement')));
      await tester.pumpAndSettle();
      expect(day, equals(0));

      // Increment day twice -> 0.5 hrs (total 0.75 hrs)
      await tester.tap(find.byKey(const Key('day_increment')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('day_increment')));
      await tester.pumpAndSettle();
      expect(day, equals(30));
      expect(find.text('0.5 hrs'), findsOneWidget);
      expect(find.text('Logged: 0.75 hrs'), findsOneWidget);

      // Increment night twice -> 0.75 hrs, then decrement once -> 0.5 hrs
      await tester.tap(find.byKey(const Key('night_increment')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('night_increment')));
      await tester.pumpAndSettle();
      expect(night, equals(45));
      expect(find.text('0.75 hrs'), findsOneWidget);
      expect(find.text('Logged: 1.25 hrs'), findsOneWidget);

      await tester.tap(find.byKey(const Key('night_decrement')));
      await tester.pumpAndSettle();
      expect(night, equals(30));
      expect(find.text('Logged: 1 hrs'), findsOneWidget);
    });

    testWidgets('Renders without overflow on a narrow 360px viewport', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        _wrapWithApp(
          Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: QuarterHourDurationPicker(
                dayMinutes: 615, // 10.25 hrs
                nightMinutes: 135, // 2.25 hrs
                actualMinutes: 750,
                onChanged: (_, _) {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('10.25 hrs'), findsOneWidget);
      expect(find.text('2.25 hrs'), findsOneWidget);
      expect(find.byType(ChoiceChip), findsNothing);
    });

    testWidgets('Displays < 1 min when actualMinutes is 0 and elapsed seconds > 0', (tester) async {
      await tester.pumpWidget(
        _wrapWithApp(
          Scaffold(
            body: QuarterHourDurationPicker(
              dayMinutes: 15,
              nightMinutes: 0,
              actualMinutes: 0,
              actualElapsedSeconds: 20,
              onChanged: (_, _) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Actual drive: < 1 min'), findsOneWidget);
      expect(find.text('Logged: 0.25 hrs'), findsOneWidget);
    });

    testWidgets('Shows legacy rounded note when editing a non-15m log', (tester) async {
      await tester.pumpWidget(
        _wrapWithApp(
          Scaffold(
            body: QuarterHourDurationPicker(
              dayMinutes: 30,
              nightMinutes: 0,
              legacyOriginalMinutes: 23,
              onChanged: (_, _) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Originally logged as 23 min — rounded up to 0.5h'),
        findsOneWidget,
      );
      expect(find.text('Total: 0.5 hrs'), findsOneWidget);
    });
  });

  group('DriveSummaryScreen Quarter-Hour Integration', () {
    testWidgets('Shows actual minutes and rounded quarter-hours and updates live', (tester) async {
      await tester.pumpWidget(
        _wrapWithApp(
          DriveSummaryScreen(
            startTime: DateTime(2026, 10, 15, 14, 0),
            endTime: DateTime(2026, 10, 15, 14, 22),
            durationMinutes: 22,
            elapsedSeconds: 22 * 60,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Actual drive: 22 min'), findsOneWidget);
      expect(find.text('Logged: 0.5 hrs'), findsOneWidget);
      expect(find.text('0.5 hrs'), findsOneWidget);

      await tester.tap(find.byKey(const Key('night_increment')));
      await tester.pumpAndSettle();
      expect(find.text('Logged: 0.75 hrs'), findsOneWidget);
    });
  });

  group('ManualAddLogScreen Quarter-Hour Integration', () {
    testWidgets('Uses quarter-hour controls for new manual drives', (tester) async {
      await tester.pumpWidget(
        _wrapWithApp(
          const ManualAddLogScreen(learnerId: 'learner-1'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Duration (Hours)'), findsOneWidget);
      expect(find.text('Total: 0 hrs'), findsOneWidget);
      expect(find.byType(ChoiceChip), findsNothing);

      await tester.tap(find.byKey(const Key('day_increment')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('day_increment')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('day_increment')));
      await tester.pumpAndSettle();
      expect(find.text('Total: 0.75 hrs'), findsOneWidget);
    });

    testWidgets('Pre-fills rounded quarter-hours and legacy notice when editing non-15m log', (tester) async {
      final legacyLog = DriveLog(
        logId: 'legacy-1',
        learnerId: 'learner-1',
        driveNumber: 1,
        supervisorUid: 'sup-1',
        supervisorName: 'Mom',
        startTime: DateTime(2026, 10, 15, 14, 0),
        endTime: DateTime(2026, 10, 15, 14, 23),
        dayMinutes: 23,
        nightMinutes: 0,
      );

      await tester.pumpWidget(
        _wrapWithApp(
          ManualAddLogScreen(
            learnerId: 'learner-1',
            existingLog: legacyLog,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Originally logged as 23 min — rounded up to 0.5h'),
        findsOneWidget,
      );
      expect(find.text('Total: 0.5 hrs'), findsOneWidget);
      expect(find.text('0.5 hrs'), findsOneWidget);
    });
  });
}
