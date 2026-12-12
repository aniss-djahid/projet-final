import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meteo_app/main.dart';
import 'package:meteo_app/models/city_catalog.dart';
import 'package:meteo_app/models/coordinates.dart';

void main() {
  test('La carte couvre les villes du catalogue', () {
    for (final city in catalog) {
      final c = coordinates[city.id]!;

      expect(c.lat, inInclusiveRange(-90, 90));

      expect(c.lon, inInclusiveRange(-180, 180));
    }
  });

  testWidgets(
    'Choisir New York depuis la carte',
    (tester) async {
      await tester.binding.setSurfaceSize(
        const Size(390, 844),
      );

      addTearDown(
        () => tester.binding.setSurfaceSize(null),
      );

      await tester.pumpWidget(const MyApp());

      Future<void> tap(Finder target) async {
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      await tap(find.text('Locations'));

      await tap(find.byTooltip('Weather map'));

      await tap(find.text('Rain'));

      await tap(find.text('New York'));

      expect(
        find.text('New York · 6.2 mm'),
        findsOneWidget,
      );

      await tap(find.text('Wind'));

      expect(
        find.text('New York · 24.0 km/h'),
        findsOneWidget,
      );

      await tap(find.text('View New York on Today'));

      expect(
        find.text('New York'),
        findsOneWidget,
      );

      expect(
        find.text('Light rain'),
        findsOneWidget,
      );
    },
  );
}