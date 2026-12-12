import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/main.dart';
import 'package:meteo_app/models/demo_cities.dart';
import 'package:meteo_app/widgets/city_card.dart';
import 'package:meteo_app/widgets/hourly_forecast.dart';
import 'package:meteo_app/widgets/weather_details.dart';

void main() {
  test('Chaque ville a un identifiant unique et 24 températures', () {
    expect(demoCities.map((c) => c.id).toSet(), hasLength(demoCities.length));
    for (final city in demoCities) {
      expect(city.hourly, hasLength(24));
      expect(city.temperature, inInclusiveRange(city.low, city.high));
    }
  });

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> openCities(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tap(tester, find.text('Locations'));
    expect(find.byType(CityCard), findsNWidgets(3));
  }

  testWidgets('Filtrer par ville ou région et effacer une recherche vide', (
    tester,
  ) async {
    await openCities(tester);
    final field = find.byType(TextField);
    await tester.enterText(field, '  YoRk ');
    await tester.pumpAndSettle();
    expect(find.byType(CityCard), findsOneWidget);
    expect(find.text('New York'), findsOneWidget);
    await tester.enterText(field, 'England');
    await tester.pumpAndSettle();
    expect(find.text('London'), findsOneWidget);
    await tester.enterText(field, 'zzzz');
    await tester.pumpAndSettle();
    expect(find.text('No matching cities'), findsOneWidget);
    await tap(tester, find.text('Show all cities'));
    expect(find.byType(CityCard), findsNWidgets(3));
  });

  testWidgets('La carte sélectionnée actualise la météo et les prévisions', (
    tester,
  ) async {
    await openCities(tester);
    await tap(tester, find.text('New York'));
    expect(find.text('New York'), findsOneWidget);
    expect(find.text('Light rain'), findsOneWidget);
    expect(find.text('Feels like 12°'), findsOneWidget);
    expect(find.text('24.0 km/h'), findsOneWidget);
    expect(find.text('6.2 mm'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(WeatherDetails),
        matching: find.text('14°'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(HourlyForecast),
        matching: find.text('14°'),
      ),
      findsWidgets,
    );
    await tap(tester, find.text('Locations'));
    expect(
      tester.widget<CityCard>(find.byKey(const ValueKey('nyc'))).selected,
      isTrue,
    );
    await tap(tester, find.text('Settings'));
    await tap(tester, find.text('°F'));
    await tap(tester, find.text('Today'));
    expect(
      find.descendant(
        of: find.byType(WeatherDetails),
        matching: find.text('57°'),
      ),
      findsOneWidget,
    );
    expect(find.text('New York'), findsOneWidget);
  });

  testWidgets('Filtre + Entrée ouvre Londres et réinitialise le filtre', (
    tester,
  ) async {
    await openCities(tester);
    await tester.enterText(find.byType(TextField), 'Lond');
    await tester.pumpAndSettle();
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Cloudy'), findsOneWidget);
    expect(find.text('L: 8°'), findsOneWidget);
    await tap(tester, find.text('Locations'));
    expect(find.byType(CityCard), findsNWidgets(3));
  });

  testWidgets('Le tri ne modifie pas la liste originale', (tester) async {
    await openCities(tester);
    for (final item in const {
      'Coldest first': 'London',
      'Warmest first': 'San Francisco',
      'City name': 'London',
      'Saved order': 'San Francisco',
    }.entries) {
      await tap(tester, find.byTooltip('Sort cities'));
      await tap(tester, find.text(item.key));
      final first = tester.widget<CityCard>(find.byType(CityCard).first);
      expect(first.city.name, item.value);
    }
    expect(demoCities.first.id, 'sf');
  });
}
