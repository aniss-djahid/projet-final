import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/main.dart';
import 'package:meteo_app/widgets/weather_details.dart';

void main() {
  testWidgets('Accueil et prévisions horaires', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('AER'), findsOneWidget);

    expect(find.text('San Francisco'), findsOneWidget);

    expect(find.text('Partly cloudy'), findsOneWidget);

    expect(
      find.descendant(
        of: find.byType(WeatherDetails),
        matching: find.text('18°'),
      ),
      findsOneWidget,
    );

    expect(find.text('Hourly forecast'), findsOneWidget);

    expect(find.text('Now'), findsOneWidget);

    // Vérification du défilement horizontal
    final list = find.byType(ListView);

    await tester.ensureVisible(list);

    final state = tester.state<ScrollableState>(
      find.descendant(
        of: list,
        matching: find.byType(Scrollable),
      ),
    );

    await tester.drag(list, const Offset(-200, 0));

    await tester.pumpAndSettle();

    expect(state.position.pixels, greaterThan(0));
  });
}