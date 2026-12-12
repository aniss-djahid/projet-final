import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/models/city_weather.dart';
import 'package:meteo_app/models/day_forecast.dart';
import 'package:meteo_app/models/demo_cities.dart';
import 'package:meteo_app/models/weather_report.dart';

import 'weather_api_test.dart' show sampleData;

void main() {
  test(
    'Les données météo restent associées à la bonne ville',
    () {
      final city = demoCities.first;

      final report = WeatherReport.fromJson(
        city.id,
        sampleData(),
      );

      final updated = city
          .withReport(report)
          .withName('Maison');

      expect(updated.name, 'Maison');

      expect(updated.temperature, -3);

      expect(updated.skyAt(1), Sky.snow);

      expect(
        updated.report?.hours[1].time,
        '2026-12-02T00:00',
      );

      expect(
        forecastFor(updated).first.high,
        1,
      );

      expect(
        forecastFor(updated).last.rainChance,
        isNull,
      );

      expect(
        () => demoCities.last.withReport(report),
        throwsFormatException,
      );
    },
  );
}