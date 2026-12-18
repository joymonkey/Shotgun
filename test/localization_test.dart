import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
import 'package:shotgun/l10n/app_localizations.dart';
import 'package:shotgun/providers/settings_provider.dart';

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
}
