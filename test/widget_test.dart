import 'package:classwork3/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // Phone jatro screen ma app chalaera bottom bar bata tab kholne
  Future<void> openPage(WidgetTester tester, String title) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.textContaining(title));
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  testWidgets('calculates area of circle', (tester) async {
    await openPage(tester, 'AreaOfCircle');

    await tester.tap(find.text('Calculate Area'));
    await tester.pump();
    expect(find.text('Please enter radius'), findsOneWidget);

    await tester.enterText(field('Radius'), '7');
    await tester.tap(find.text('Calculate Area'));
    await tester.pump();
    expect(find.text('Area: 153.94'), findsOneWidget);
  });

  testWidgets('does arithmetic and blocks division by zero', (tester) async {
    await openPage(tester, 'Arithmetic');
    await tester.enterText(field('First number'), '12');
    await tester.enterText(field('Second number'), '-4');

    for (final (button, result) in [
      ('Add', '8'),
      ('Subtract', '16'),
      ('Multiply', '-48'),
      ('Divide', '-3'),
    ]) {
      await tester.tap(find.text(button));
      await tester.pump();
      expect(find.text('Result: $result'), findsOneWidget);
    }

    await tester.enterText(field('Second number'), '0');
    await tester.tap(find.text('Divide'));
    await tester.pump();
    expect(find.text('Cannot divide by zero'), findsOneWidget);
    expect(find.textContaining('Result:'), findsNothing);
  });

  testWidgets('calculates simple interest', (tester) async {
    await openPage(tester, 'Interest');
    await tester.enterText(field('Principal'), '1000');
    await tester.enterText(field('Rate (%)'), '5');
    await tester.enterText(field('Time (years)'), '2');
    await tester.tap(find.text('Calculate Interest'));
    await tester.pump();
    expect(find.text('Simple Interest: 100.00'), findsOneWidget);
  });

  testWidgets('adds, views and deletes a student', (tester) async {
    await openPage(tester, 'Student');
    await tester.enterText(field('First Name'), 'Anil');
    await tester.enterText(field('Last Name'), 'KC');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pokhara').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Student'));
    await tester.pump();
    expect(find.text('Total students: 1'), findsOneWidget);

    await tester.tap(find.text('View Students'));
    await tester.pumpAndSettle();
    expect(find.text('Anil KC'), findsOneWidget);
    expect(find.text('Pokhara'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();
    expect(find.text('No Data'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Total students: 0'), findsOneWidget);
  });

  testWidgets('keeps page data when switching tabs', (tester) async {
    await openPage(tester, 'Student');
    await tester.enterText(field('First Name'), 'Anil');
    await tester.tap(find.textContaining('AreaOfCircle'));
    await tester.pumpAndSettle();
    expect(find.text('Calculate Area'), findsOneWidget);
    expect(find.text('Add Student'), findsNothing);

    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();
    expect(find.text('Anil'), findsOneWidget);
  });

  for (final (tab, labels, button, result) in [
    ('AreaOfCircle', ['Radius'], 'Calculate Area', 'Area:'),
    ('Arithmetic', ['First number', 'Second number'], 'Add', 'Result:'),
    (
      'Interest',
      ['Principal', 'Rate (%)', 'Time (years)'],
      'Calculate Interest',
      'Simple Interest:',
    ),
  ]) {
    testWidgets('reset clears the $tab page', (tester) async {
      await openPage(tester, tab);

      // Validation ka error haru hatcha ki hatdaina check garne
      await tester.tap(find.text(button));
      await tester.pump();
      expect(find.textContaining('Please enter'), findsNWidgets(labels.length));
      await tester.tap(find.text('Reset'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Please enter'), findsNothing);

      // Value ra result khali huncha ki hudaina check garne
      for (final label in labels) {
        await tester.enterText(field(label), '5');
      }
      await tester.tap(find.text(button));
      await tester.pump();
      expect(find.textContaining(result), findsOneWidget);
      await tester.tap(find.text('Reset'));
      await tester.pumpAndSettle();
      expect(find.textContaining(result), findsNothing);
      for (final label in labels) {
        final input = tester.widget<TextFormField>(field(label));
        expect(input.controller!.text, isEmpty);
      }
    });
  }
}
