import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/config/state_rules.dart';
import 'package:shotgun/l10n/app_localizations.dart';
import 'package:shotgun/widgets/pdf_export_dialog.dart';

void main() {
  Widget buildHost({
    required String initialName,
    DateTime? initialPermitIssueDate,
    required StateRules rules,
    required void Function(PdfExportDialogResult?) onResult,
  }) {
    return MaterialApp(
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(
        body: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async {
              final result = await showPdfExportConfirmDialog(
                context: context,
                initialLearnerName: initialName,
                initialPermitIssueDate: initialPermitIssueDate,
                stateRules: rules,
              );
              onResult(result);
            },
            child: const Text('Open'),
          ),
        ),
      ),
    );
  }

  testWidgets(
    'MA defaults initials switch OFF, allows editing name & toggling ON',
    (tester) async {
      PdfExportDialogResult? result;
      await tester.pumpWidget(
        buildHost(
          initialName: 'Alex',
          rules: supportedStates['MA']!,
          onResult: (r) => result = r,
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // Reminder, initial learner name, and blank permit date hint are displayed.
      expect(
        find.textContaining('edit individual drive sessions in the Logbook'),
        findsOneWidget,
      );
      expect(find.widgetWithText(TextField, 'Alex'), findsOneWidget);
      expect(
        find.text('Leave blank to write in after printing'),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.close), findsNothing);
      expect(find.textContaining('Permit #'), findsNothing);

      // Initials switch defaults OFF for Massachusetts.
      final switchFinder = find.byType(Switch);
      expect(switchFinder, findsOneWidget);
      expect(tester.widget<Switch>(switchFinder).value, isFalse);

      // Edit learner name and toggle initials ON.
      await tester.enterText(find.byType(TextField), '  Alex Jordan  ');
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();
      expect(tester.widget<Switch>(switchFinder).value, isTrue);

      await tester.tap(find.text('Export PDF'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.learnerName, equals('Alex Jordan'));
      expect(result!.permitIssueDate, isNull);
      expect(result!.includeInitialsColumn, isTrue);
    },
  );

  testWidgets(
    'Permit Issue Date shows existing value, can be confirmed unchanged or cleared',
    (tester) async {
      final initialDate = DateTime(2026, 6, 15);
      PdfExportDialogResult? result;
      await tester.pumpWidget(
        buildHost(
          initialName: 'Jamie',
          initialPermitIssueDate: initialDate,
          rules: supportedStates['MA']!,
          onResult: (r) => result = r,
        ),
      );

      // Confirm unchanged
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Jun 15, 2026'), findsOneWidget);
      expect(find.byIcon(Icons.close), findsOneWidget);
      expect(find.textContaining('Permit #'), findsNothing);

      await tester.tap(find.text('Export PDF'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.permitIssueDate, equals(initialDate));

      // Clear date
      result = null;
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      expect(
        find.text('Leave blank to write in after printing'),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.close), findsNothing);

      await tester.tap(find.text('Export PDF'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.permitIssueDate, isNull);
    },
  );

  testWidgets(
    'Tapping Permit Issue Date row opens date picker and returns selected date',
    (tester) async {
      PdfExportDialogResult? result;
      await tester.pumpWidget(
        buildHost(
          initialName: 'Morgan',
          rules: supportedStates['MA']!,
          onResult: (r) => result = r,
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Leave blank to write in after printing'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close), findsOneWidget);

      await tester.tap(find.text('Export PDF'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.permitIssueDate, isNotNull);
    },
  );

  testWidgets(
    'VA defaults initials switch ON and allows toggling OFF',
    (tester) async {
      PdfExportDialogResult? result;
      await tester.pumpWidget(
        buildHost(
          initialName: 'Sam',
          rules: supportedStates['VA']!,
          onResult: (r) => result = r,
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final switchFinder = find.byType(Switch);
      expect(switchFinder, findsOneWidget);
      expect(tester.widget<Switch>(switchFinder).value, isTrue);

      await tester.tap(switchFinder);
      await tester.pumpAndSettle();
      expect(tester.widget<Switch>(switchFinder).value, isFalse);

      await tester.tap(find.text('Export PDF'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.learnerName, equals('Sam'));
      expect(result!.includeInitialsColumn, isFalse);
    },
  );

  testWidgets('Clearing learner name disables Export PDF button', (tester) async {
    await tester.pumpWidget(
      buildHost(
        initialName: 'Taylor',
        rules: supportedStates['MA']!,
        onResult: (_) {},
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final exportButtonFinder = find.widgetWithText(ElevatedButton, 'Export PDF');
    expect(tester.widget<ElevatedButton>(exportButtonFinder).onPressed, isNotNull);

    await tester.enterText(find.byType(TextField), '   ');
    await tester.pumpAndSettle();

    expect(tester.widget<ElevatedButton>(exportButtonFinder).onPressed, isNull);
  });
}
