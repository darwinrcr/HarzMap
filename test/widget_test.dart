import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:harzmap/app.dart';

void main() {
  testWidgets('Startansicht zeigt deutsche Inhalte und öffnet die App-Info', (
    tester,
  ) async {
    await tester.pumpWidget(const HarzMapApp());
    await tester.pumpAndSettle();

    expect(find.text('HarzMap'), findsOneWidget);
    expect(find.text('Der Harz wartet auf dich.'), findsOneWidget);
    expect(
      Localizations.localeOf(tester.element(find.byType(Scaffold))),
      const Locale('de'),
    );

    await tester.ensureVisible(find.text('Über HarzMap'));
    await tester.tap(find.text('Über HarzMap'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Schön, dass du da bist.'), findsOneWidget);
    expect(find.textContaining('Stadt für Stadt'), findsOneWidget);

    await tester.tap(find.text('Schließen'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Der Harz wartet auf dich.'), findsOneWidget);
  });

  testWidgets('Kleines Display mit großer Schrift bleibt bedienbar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const HarzMapApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.scrollUntilVisible(find.text('Über HarzMap'), 200);
    await tester.tap(find.text('Über HarzMap'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Schließen'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
