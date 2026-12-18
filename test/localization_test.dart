import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:shotgun/config/license_path.dart';
import 'package:shotgun/config/license_path_es.dart';
import 'package:shotgun/config/road_type_options.dart';
import 'package:shotgun/config/state_rules.dart';
import 'package:shotgun/config/state_rules_es.dart';
import 'package:shotgun/config/weather_options.dart';
import 'package:shotgun/data/curriculum_data.dart';
import 'package:shotgun/l10n/app_localizations.dart';
import 'package:shotgun/providers/settings_provider.dart';

void main() {
  group('Long-form Spanish Content Parity', () {
    test('Every supported US state + DC has Spanish notes', () {
      for (final entry in supportedStates.entries) {
        expect(
          stateNotesEs.containsKey(entry.key),
          isTrue,
          reason: 'Missing Spanish notes for state ${entry.key}',
        );
        final esNotes = entry.value.localizedNotes(const Locale('es'));
        expect(esNotes, isNotEmpty);
        expect(esNotes, isNot(equals(entry.value.notes)));
      }
    });

    test('Every state-specific LicensePath has matching Spanish roadmap', () {
      for (final entry in licensePaths.entries) {
        expect(
          licensePathsEs.containsKey(entry.key),
          isTrue,
          reason: 'Missing Spanish license path for ${entry.key}',
        );
        final enPath = entry.value;
        final esPath = licensePathFor(entry.key, locale: const Locale('es'));
        expect(esPath.holdingMonths, equals(enPath.holdingMonths));
        expect(esPath.steps.length, equals(enPath.steps.length));
        for (var i = 0; i < enPath.steps.length; i++) {
          expect(esPath.steps[i].title, isNotEmpty);
          expect(esPath.steps[i].summary, isNotEmpty);
          expect(
            esPath.steps[i].details.length,
            equals(enPath.steps[i].details.length),
          );
        }
      }

      // Generic fallback path
      final genericEs = licensePathFor('ZZ', locale: const Locale('es'));
      expect(genericEs.steps.length, equals(genericPath.steps.length));
    });

    test('Spanish curriculum matches English phase, lesson, and task IDs 1-to-1', () {
      final enPhases = CurriculumData.phasesForLocale(const Locale('en'));
      final esPhases = CurriculumData.phasesForLocale(const Locale('es'));

      expect(esPhases.length, equals(enPhases.length));
      for (var p = 0; p < enPhases.length; p++) {
        expect(esPhases[p].id, equals(enPhases[p].id));
        expect(esPhases[p].phaseNumber, equals(enPhases[p].phaseNumber));
        expect(esPhases[p].lessons.length, equals(enPhases[p].lessons.length));
        for (var l = 0; l < enPhases[p].lessons.length; l++) {
          final enL = enPhases[p].lessons[l];
          final esL = esPhases[p].lessons[l];
          expect(esL.id, equals(enL.id));
          expect(esL.lessonNumber, equals(enL.lessonNumber));
          expect(esL.tasks.length, equals(enL.tasks.length));
          for (var t = 0; t < enL.tasks.length; t++) {
            expect(esL.tasks[t].id, equals(enL.tasks[t].id));
            expect(esL.tasks[t].title, isNotEmpty);
            expect(esL.tasks[t].description, isNotEmpty);
          }
        }
      }

      expect(
        CurriculumData.attributionsForLocale(const Locale('es')).length,
        equals(CurriculumData.attributions.length),
      );
    });
  });

  group('SettingsProvider Locale Override', () {
    test('Persists and clears locale override in SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({});
      final provider = SettingsProvider();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(provider.localeCode, isNull);
      expect(provider.localeOverride, isNull);

      await provider.updateLocaleCode('es');
      expect(provider.localeCode, equals('es'));
      expect(provider.localeOverride, equals(const Locale('es')));

      await provider.updateLocaleCode(null);
      expect(provider.localeCode, isNull);
      expect(provider.localeOverride, isNull);
    });
  });

  group('AppLocalizations Widget Rendering', () {
    testWidgets('Renders Spanish UI strings and option labels', (tester) async {
      late String clearWeatherEs;
      late String roadHighwayEs;
      late String startDriveEs;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('es'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Builder(
            builder: (context) {
              clearWeatherEs = localizedWeatherLabel(context, 'clear');
              roadHighwayEs = localizedRoadTypeLabel(context, 'highway');
              startDriveEs = AppLocalizations.of(context)!.homeStartDrive;
              return Scaffold(body: Text(startDriveEs));
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(clearWeatherEs, equals('Despejado / Seco'));
      expect(roadHighwayEs, equals('Autopista'));
      expect(startDriveEs, equals('INICIAR MANEJO'));
      expect(find.text('INICIAR MANEJO'), findsOneWidget);
    });
  });
}
