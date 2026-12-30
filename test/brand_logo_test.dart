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

      // Clear deferred post-frame handoff and anchor ticker at t=0
      await tester.pump();
      await tester.pump();
      expect(finishedCount, equals(0));
      await tester.pump(const Duration(milliseconds: 700));
      expect(finishedCount, equals(0));

      await tester.pump(const Duration(milliseconds: 750));
      expect(finishedCount, equals(1));
    });

    testWidgets('holds steady while isReady is false, then plays once ready',
        (tester) async {
      var finishedCount = 0;

      Widget buildSplash({required bool isReady}) {
        return MaterialApp(
          home: ShotgunIntroSplash(
            isReady: isReady,
            onFinished: () => finishedCount++,
          ),
        );
      }

      await tester.pumpWidget(buildSplash(isReady: false));
      await tester.pump(const Duration(milliseconds: 2000));
      expect(finishedCount, equals(0));

      // Tap should be ignored while still loading
      await tester.tap(find.byType(ShotgunIntroSplash));
      await tester.pump();
      expect(finishedCount, equals(0));

      // Becoming ready starts the deferred intro animation and anchors ticker at t=0
      await tester.pumpWidget(buildSplash(isReady: true));
      await tester.pump();
      await tester.pump();
      expect(finishedCount, equals(0));

      await tester.pump(const Duration(milliseconds: 700));
      expect(finishedCount, equals(0));

      await tester.pump(const Duration(milliseconds: 750));
      expect(finishedCount, equals(1));
    });

    testWidgets('tap skips intro immediately when ready', (tester) async {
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
