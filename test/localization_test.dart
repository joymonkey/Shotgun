import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import 'package:shotgun/config/license_path.dart';
import 'package:shotgun/config/license_path_es.dart';
import 'package:shotgun/config/license_path_fr.dart';
import 'package:shotgun/config/license_path_pt.dart';
import 'package:shotgun/config/road_type_options.dart';
import 'package:shotgun/config/state_rules.dart';
import 'package:shotgun/config/state_rules_es.dart';
import 'package:shotgun/config/state_rules_fr.dart';
import 'package:shotgun/config/state_rules_pt.dart';
import 'package:shotgun/config/weather_options.dart';
import 'package:shotgun/data/curriculum_data.dart';
import 'package:shotgun/data/database_helper.dart';
import 'package:shotgun/l10n/app_localizations.dart';
import 'package:shotgun/providers/active_drive_provider.dart';
import 'package:shotgun/providers/curriculum_provider.dart';
import 'package:shotgun/providers/drive_hours_provider.dart';
import 'package:shotgun/providers/settings_provider.dart';
import 'package:shotgun/screens/drive_summary_screen.dart';
import 'package:shotgun/screens/manual_add_log_screen.dart';
import 'package:shotgun/theme/app_theme.dart';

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

void main() {
  const translatedLocales = [
    ('es', stateNotesEs, licensePathsEs),
    ('pt', stateNotesPt, licensePathsPt),
    ('fr', stateNotesFr, licensePathsFr),
  ];

  group('Long-form Translated Content Parity (es, pt, fr)', () {
    for (final (langCode, notesMap, pathsMap) in translatedLocales) {
      final locale = Locale(langCode);

      test('Every supported US state + DC has $langCode notes', () {
        for (final entry in supportedStates.entries) {
          expect(
            notesMap.containsKey(entry.key),
            isTrue,
            reason: 'Missing $langCode notes for state ${entry.key}',
          );
          final localized = entry.value.localizedNotes(locale);
          expect(localized, isNotEmpty);
          expect(localized, isNot(equals(entry.value.notes)));
        }
      });

      test('Every state-specific LicensePath has matching $langCode roadmap', () {
        for (final entry in licensePaths.entries) {
          expect(
            pathsMap.containsKey(entry.key),
            isTrue,
            reason: 'Missing $langCode license path for ${entry.key}',
          );
          final enPath = entry.value;
          final localizedPath = licensePathFor(entry.key, locale: locale);
          expect(localizedPath.holdingMonths, equals(enPath.holdingMonths));
          expect(localizedPath.steps.length, equals(enPath.steps.length));
          for (var i = 0; i < enPath.steps.length; i++) {
            expect(localizedPath.steps[i].title, isNotEmpty);
            expect(localizedPath.steps[i].summary, isNotEmpty);
            expect(
              localizedPath.steps[i].details.length,
              equals(enPath.steps[i].details.length),
            );
          }
        }

        final genericLocalized = licensePathFor('ZZ', locale: locale);
        expect(genericLocalized.steps.length, equals(genericPath.steps.length));
      });

      test('$langCode curriculum matches English phase, lesson, and task IDs 1-to-1', () {
        final enPhases = CurriculumData.phasesForLocale(const Locale('en'));
        final locPhases = CurriculumData.phasesForLocale(locale);

        expect(locPhases.length, equals(enPhases.length));
        for (var p = 0; p < enPhases.length; p++) {
          expect(locPhases[p].id, equals(enPhases[p].id));
          expect(locPhases[p].phaseNumber, equals(enPhases[p].phaseNumber));
          expect(locPhases[p].lessons.length, equals(enPhases[p].lessons.length));
          for (var l = 0; l < enPhases[p].lessons.length; l++) {
            final enL = enPhases[p].lessons[l];
            final locL = locPhases[p].lessons[l];
            expect(locL.id, equals(enL.id));
            expect(locL.lessonNumber, equals(enL.lessonNumber));
            expect(locL.tasks.length, equals(enL.tasks.length));
            for (var t = 0; t < enL.tasks.length; t++) {
              expect(locL.tasks[t].id, equals(enL.tasks[t].id));
              expect(locL.tasks[t].title, isNotEmpty);
              expect(locL.tasks[t].description, isNotEmpty);
            }
          }
        }

        expect(
          CurriculumData.attributionsForLocale(locale).length,
          equals(CurriculumData.attributions.length),
        );
      });
    }
  });

  group('SettingsProvider Locale Override', () {
    test('Persists en, es, pt, fr and clears locale override', () async {
      SharedPreferences.setMockInitialValues({});
      final provider = SettingsProvider();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(provider.localeCode, isNull);
      expect(provider.localeOverride, isNull);

      for (final code in ['es', 'pt', 'fr', 'en']) {
        await provider.updateLocaleCode(code);
        expect(provider.localeCode, equals(code));
        expect(provider.localeOverride, equals(Locale(code)));
      }

      await provider.updateLocaleCode(null);
      expect(provider.localeCode, isNull);
      expect(provider.localeOverride, isNull);
    });
  });

  group('AppLocalizations Widget Rendering', () {
    final samples = [
      ('es', 'Despejado / Seco', 'Autopista', 'INICIAR MANEJO'),
      ('pt', 'Limpo / Seco', 'Rodovia / Via expressa', 'INICIAR SESSÃO'),
      ('fr', 'Clair / Sec', 'Autoroute / Voie rapide', 'DÉMARRER'),
    ];

    for (final (code, expectedWeather, expectedRoad, expectedStart) in samples) {
      testWidgets('Renders $code UI strings and option labels', (tester) async {
        late String clearWeather;
        late String roadHighway;
        late String startDrive;

        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(code),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Builder(
              builder: (context) {
                clearWeather = localizedWeatherLabel(context, 'clear');
                roadHighway = localizedRoadTypeLabel(context, 'highway');
                startDrive = AppLocalizations.of(context)!.homeStartDrive;
                return Scaffold(body: Text(startDrive));
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(clearWeather, equals(expectedWeather));
        expect(roadHighway, equals(expectedRoad));
        expect(startDrive, equals(expectedStart));
        expect(find.text(expectedStart), findsOneWidget);
      });
    }
  });

  group('Localized Screen Layouts (Zero RenderFlex Overflow on 360px Phone)', () {
    setUpAll(() {
      DatabaseHelper.setDatabaseForTesting(_EmptyDatabase());
    });

    tearDownAll(() {
      DatabaseHelper.setDatabaseForTesting(null);
    });

    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    Widget buildLocalizedApp(String code, Widget home) {
      return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider(create: (_) => DriveHoursProvider()),
          ChangeNotifierProvider(create: (_) => ActiveDriveProvider()),
          ChangeNotifierProvider(create: (_) => CurriculumProvider()),
        ],
        child: MaterialApp(
          theme: AppTheme.darkTheme,
          locale: Locale(code),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: home,
        ),
      );
    }

    for (final code in ['en', 'es', 'pt', 'fr']) {
      testWidgets(
        'DriveSummaryScreen ($code) renders without overflow (empty & graded skills + modal)',
        (tester) async {
          await tester.binding.setSurfaceSize(const Size(360, 800));
          addTearDown(() => tester.binding.setSurfaceSize(null));

          final firstTaskId =
              CurriculumData.phasesForLocale(Locale(code)).first.lessons.first.tasks.first.id;
          final start = DateTime(2026, 6, 15, 14, 0);
          final end = DateTime(2026, 6, 15, 14, 45);

          // 1. Without initial evaluations ("+ Tag Skills" / "+ Agregar habilidades" / "+ Noter des compétences")
          await tester.pumpWidget(
            buildLocalizedApp(
              code,
              DriveSummaryScreen(
                startTime: start,
                endTime: end,
                durationMinutes: 45,
                elapsedSeconds: 45 * 60,
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          // 2. With graded evaluation ("+ Edit Skills" / "+ Editar habilidades") + open skills modal
          await tester.pumpWidget(
            buildLocalizedApp(
              code,
              DriveSummaryScreen(
                startTime: start,
                endTime: end,
                durationMinutes: 45,
                elapsedSeconds: 45 * 60,
                initialEvaluations: {firstTaskId: 2},
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          final addIconFinder = find.byIcon(Icons.add).last;
          await tester.ensureVisible(addIconFinder);
          await tester.pumpAndSettle();
          await tester.tap(addIconFinder);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'ManualAddLogScreen ($code) renders without overflow (+ skills modal)',
        (tester) async {
          await tester.binding.setSurfaceSize(const Size(360, 800));
          addTearDown(() => tester.binding.setSurfaceSize(null));

          await tester.pumpWidget(
            buildLocalizedApp(
              code,
              const ManualAddLogScreen(learnerId: 'learner_1'),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          final addIconFinder = find.byIcon(Icons.add).last;
          await tester.ensureVisible(addIconFinder);
          await tester.pumpAndSettle();
          await tester.tap(addIconFinder);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}
