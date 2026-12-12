import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/main.dart';

void main() {
  testWidgets('Navigation et conservation du défilement',
      (tester) async {

    await tester.pumpWidget(const MyApp());

    final list = find.byType(ListView);

    await tester.ensureVisible(list);

    await tester.drag(
      list,
      const Offset(-200, 0),
    );

    await tester.pumpAndSettle();

    double position() => tester.state<ScrollableState>(
      find.descendant(
        of: list,
        matching: find.byType(Scrollable),
      ),
    ).position.pixels;

    final before = position();

    expect(before, greaterThan(0));

    // Vérification des paramètres
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(
      find.text('Temperature · °C'),
      findsOneWidget,
    );

    // Vérification des favoris
    await tester.tap(find.text('Locations'));
    await tester.pumpAndSettle();

    expect(
      find.text('San Francisco · 18°'),
      findsOneWidget,
    );

    // Retour à l'accueil
    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();

    expect(
      find.text('Hourly forecast'),
      findsOneWidget,
    );

    expect(position(), before);
  });
}