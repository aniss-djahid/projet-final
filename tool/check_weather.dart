import 'dart:io';

import 'package:meteo_app/models/city_catalog.dart';
import 'package:meteo_app/services/weather_api.dart';

Future<void> main(List<String> args) async {
  final id = args.isEmpty ? 'tor' : args.first;

  try {
    final report = await WeatherApi.load(id);

    final city = catalog.firstWhere(
      (c) => c.id == id,
    );

    stdout.writeln(
      '${city.name} · ${report.current.time}',
    );

    stdout.writeln(
      'Température : ${report.current.temperature} °C',
    );

    stdout.writeln(
      'Ressenti : ${report.feelsLike} °C',
    );

    stdout.writeln(
      'Vent : ${report.wind} km/h',
    );

    stdout.writeln(
      'Précipitations : ${report.precipitation} mm',
    );

    stdout.writeln(
      '${report.hours.length} heures · ${report.days.length} jours',
    );

    stdout.writeln(
      'Source : https://open-meteo.com/',
    );

    stdout.writeln(
      'CC BY 4.0 · https://creativecommons.org/licenses/by/4.0/',
    );
  } catch (error) {
    stderr.writeln(
      'Météo indisponible pour $id : $error',
    );

    exitCode = 1;
  }
}