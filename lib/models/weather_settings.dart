import 'package:flutter/material.dart';

enum WindUnit { kmh, mph, ms }

enum RainUnit { mm, inches }

// Une seule instance, partagée entre les trois onglets pendant la session.
class WeatherSettings extends ChangeNotifier {
  bool fahrenheit = false;
  WindUnit windUnit = WindUnit.kmh;
  RainUnit rainUnit = RainUnit.mm;
  ThemeMode appearance = ThemeMode.system;
  bool severeAlerts = false;
  bool rainNotifications = false;
  bool useLocation = false;

  // L'écran de navigation écoute ce changement et reconstruit les onglets.
  void update(void Function() change) {
    change();
    notifyListeners();
  }

  // On garde les valeurs de départ en °C, km/h et mm.
  String temperature(int celsius) {
    final value = fahrenheit ? (celsius * 9 / 5 + 32).round() : celsius;
    return '$value°';
  }

  String get windLabel => switch (windUnit) {
    WindUnit.kmh => 'km/h',
    WindUnit.mph => 'mph',
    WindUnit.ms => 'm/s',
  };

  String wind(double kmh) {
    final speed = switch (windUnit) {
      WindUnit.kmh => kmh,
      WindUnit.mph => kmh / 1.609344,
      WindUnit.ms => kmh / 3.6,
    };
    return '${speed.toStringAsFixed(1)} $windLabel';
  }

  String rain(double mm) {
    if (rainUnit == RainUnit.inches) {
      return '${(mm / 25.4).toStringAsFixed(2)} in';
    }
    return '${mm.toStringAsFixed(1)} mm';
  }
}
