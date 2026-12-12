import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/main.dart';
import 'package:meteo_app/models/demo_cities.dart';
import 'package:meteo_app/models/weather_alert.dart';

void main() {
  test(
    'Les seuils incluent la valeur limite et respectent la ville',
    () {
      final city = demoCities.first;

      final high = WeatherAlert(
        city.id,
        city.high.toDouble(),
        true,
      );

      final low = WeatherAlert(
        city.id,
        city.low.toDouble(),
        false,
      );

      expect(high.matches(city), isTrue);
      expect(low.matches(city), isTrue);

      expect(
        high.matches(demoCities.last),
        isFalse,
      );

      expect(
        WeatherAlert.fromJson(high.toJson()).matches(city),
        isTrue,
      );
    },
  );

  testWidgets(
    'Créer, modifier et supprimer une alerte',
    (tester) async {
      await tester.binding.setSurfaceSize(
        const Size(390, 844),
      );

      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const MyApp());

      Future<void> tap(Finder target) async {
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      await tap(find.byTooltip('Weather alerts'));

      await tap(find.text('New alert'));

      await tap(find.text('Save'));

      expect(
        find.text('Enter -100 to 70 °C'),
        findsOneWidget,
      );

      final field = find.byType(TextFormField);

      await tester.enterText(field, '20');

      await tap(find.text('Save'));

      expect(
        find.text('Threshold reached'),
        findsOneWidget,
      );

      await tap(find.byTooltip('Edit alert'));

      await tester.enterText(field, '30');

      await tap(find.text('Save'));

      expect(
        find.text('Not reached'),
        findsOneWidget,
      );

      await tap(find.byTooltip('Delete alert'));

      await tap(find.text('Cancel'));

      expect(
        find.text('Not reached'),
        findsOneWidget,
      );

      await tap(find.byTooltip('Delete alert'));

      await tap(find.text('Delete'));

      expect(
        find.text('No alerts yet'),
        findsOneWidget,
      );
    },
  );
}