import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/config/app_config.dart';
import 'package:shotgun/services/app_lifecycle_service.dart';
import 'package:shotgun/widgets/shotgun_intro_splash.dart';
import 'package:shotgun/widgets/shotgun_logo.dart';

void main() {
  group('ShotgunLogo & Lockup', () {
    testWidgets('renders detailed, compact, and monochrome variants cleanly',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                ShotgunLogo(size: 120, detail: ShotgunLogoDetail.detailed),
                ShotgunLogo(size: 28, detail: ShotgunLogoDetail.compact),
                ShotgunLogo(
                  size: 64,
                  monochrome: true,
                  monochromeColor: Colors.white,
                ),
                ShotgunLogo(
                  size: 48,
                  showBackground: true,
                  plungerPress: 0.5,
                  tickSweep: 0.4,
                  roadScroll: 0.3,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(ShotgunLogo), findsNWidgets(4));
      expect(tester.takeException(), isNull);
    });

    testWidgets('ShotgunLogoLockup reflects dynamic AppConfig naming',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShotgunLogoLockup(iconSize: 72),
          ),
        ),
      );

      expect(find.text(AppConfig.shortName.toUpperCase()), findsOneWidget);
      expect(find.text('LEARNER LOG'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('ShotgunIntroSplash', () {
    testWidgets('completes automatically and invokes onFinished once',
        (tester) async {
      var finishedCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: ShotgunIntroSplash(
            onFinished: () => finishedCount++,
          ),
        ),
      );

      expect(finishedCount, equals(0));
      await tester.pump(const Duration(milliseconds: 450));
      expect(finishedCount, equals(0));

      await tester.pump(const Duration(milliseconds: 500));
      expect(finishedCount, equals(1));
    });

    testWidgets('tap skips intro immediately', (tester) async {
      var finishedCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: ShotgunIntroSplash(
            onFinished: () => finishedCount++,
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 100));
      expect(finishedCount, equals(0));

      await tester.tap(find.byType(ShotgunIntroSplash));
      await tester.pump();
      expect(finishedCount, equals(1));
    });

    testWidgets('honors MediaQuery.disableAnimations', (tester) async {
      var finishedCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: ShotgunIntroSplash(
              onFinished: () => finishedCount++,
            ),
          ),
        ),
      );

      await tester.pump();
      expect(finishedCount, equals(1));
    });
  });

  group('AppLifecycleService', () {
    test('handles missing platform channel gracefully on Android', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      try {
        final result = await AppLifecycleService.moveToBackground();
        expect(result, isFalse);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    test('no-ops on non-Android platforms', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        final result = await AppLifecycleService.moveToBackground();
        expect(result, isFalse);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  });
}
