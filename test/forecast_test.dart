import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/models/city_catalog.dart';
import 'package:meteo_app/models/day_forecast.dart';

void main() {
  test('Sept jours par ville avec des plages cohérentes', () {
    for (final city in catalog) {
      final list = forecastFor(city);

      expect(list.length, 7);
      expect(list.first.high, city.high);

      for (final d in list) {
        expect(d.high, greaterThanOrEqualTo(d.low));
      }
    }
  });
}