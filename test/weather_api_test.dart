import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:meteo_app/services/weather_api.dart';

Map<String, dynamic> sampleData() {
  final start = DateTime.utc(2026, 12, 1);

  return {
    'current': {
      'time': '2026-12-01T23:15',
      'temperature_2m': -2.5,
      'apparent_temperature': -4,
      'wind_speed_10m': 12,
      'precipitation': 0.2,
      'weather_code': 71,
      'is_day': 0,
    },

    'hourly': {
      'time': List.generate(48, (i) {
        final date = start.add(Duration(hours: i));

        return date.toIso8601String().substring(0, 16);
      }),

      'temperature_2m': List.filled(48, -3),

      'weather_code': List.filled(48, 71),

      'is_day': List.filled(48, 0),
    },

    'daily': {
      'time': List.generate(7, (i) {
        final date = start.add(Duration(days: i));

        return date.toIso8601String().substring(0, 10);
      }),

      'temperature_2m_min': List.filled(7, -6),

      'temperature_2m_max': List.filled(7, 1),

      'weather_code': List.filled(7, 71),

      'precipitation_probability_max': [
        80,
        50,
        25,
        10,
        0,
        45,
        null,
      ],
    },
  };
}

void main() {
  test(
    'Toronto, météo actuelle et passage à minuit',
    () async {
      final client = MockClient((request) async {
        expect(
          request.url.host,
          'api.open-meteo.com',
        );

        expect(
          request.url.queryParameters['latitude'],
          '43.65',
        );

        expect(
          request.url.queryParameters['longitude'],
          '-79.38',
        );

        return http.Response(
          jsonEncode(sampleData()),
          200,
        );
      });

      addTearDown(client.close);

      final report = await WeatherApi.load(
        'tor',
        client: client,
      );

      expect(report.current.temperature, -2.5);

      expect(report.current.isDay, isFalse);

      expect(report.hours.length, 24);

      expect(
        report.hours[1].time,
        '2026-12-02T00:00',
      );

      expect(report.days.length, 7);

      expect(report.days.first.rainChance, 80);

      expect(report.days.last.rainChance, isNull);
    },
  );

  test('Erreur du serveur météo', () async {
    final client = MockClient(
      (_) async => http.Response('', 503),
    );

    addTearDown(client.close);

    await expectLater(
      WeatherApi.load('tor', client: client),
      throwsA(isA<http.ClientException>()),
    );
  });
}