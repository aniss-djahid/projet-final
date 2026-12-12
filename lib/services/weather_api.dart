import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/coordinates.dart';
import '../models/weather_report.dart';

class WeatherApi {
  static Future<WeatherReport> load(
    String cityId, {
    http.Client? client,
  }) async {
    final point = coordinates[cityId];

    if (point == null) {
      throw ArgumentError('Unknown city: $cityId');
    }

    // Construction de la requête
    final uri = Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',

      {
        'latitude': point.lat.toString(),

        'longitude': point.lon.toString(),

        'timezone': 'auto',

        'forecast_days': '7',

        'current':
            'temperature_2m,apparent_temperature,precipitation,'
            'weather_code,wind_speed_10m,is_day',

        'hourly':
            'temperature_2m,weather_code,is_day',

        'daily':
            'temperature_2m_min,temperature_2m_max,'
            'precipitation_probability_max,weather_code',
      },
    );

    final connection = client ?? http.Client();

    try {
      final response = await connection
          .get(uri)
          .timeout(const Duration(seconds: 12));

      if (response.statusCode != 200) {
        throw http.ClientException(
          'HTTP ${response.statusCode}',
          uri,
        );
      }

      // Conversion de la réponse du serveur
      final data = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      if (data is! Map<String, dynamic>) {
        throw const FormatException(
          'Invalid weather response',
        );
      }

      return WeatherReport.fromJson(cityId, data);
    } finally {
      if (client == null) {
        connection.close();
      }
    }
  }
}