import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/city_book.dart';
import '../models/city_catalog.dart';
import '../models/weather_alert.dart';
import '../models/weather_settings.dart';

class LocalStore {
  static SharedPreferences? _prefs;

  static const key = 'aer.state.v1';

  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (error) {
      _prefs = null;
      debugPrint('Storage unavailable: $error');
    }
  }

  // Sauvegarde des favoris, réglages et alertes
  static Future<void> save(
    CityBook book,
    WeatherSettings s,
    List<WeatherAlert> alerts,
  ) async {
    if (_prefs == null) return;

    final data = {
      'cities': [
        for (final c in book.cities)
          {
            'id': c.id,
            'name': c.name,
          },
      ],

      'selected': book.selectedId,
      'fahrenheit': s.fahrenheit,
      'wind': s.windUnit.name,
      'rain': s.rainUnit.name,
      'appearance': s.appearance.name,
      'severe': s.severeAlerts,
      'notifications': s.rainNotifications,
      'location': s.useLocation,

      'alerts': [
        for (final a in alerts) a.toJson(),
      ],
    };

    try {
      final ok = await _prefs!.setString(
        key,
        jsonEncode(data),
      );

      if (!ok) {
        debugPrint('Could not save AER data.');
      }
    } catch (error) {
      debugPrint('Save failed: $error');
    }
  }

  // Récupération des données au lancement
  static void restore(
    CityBook book,
    WeatherSettings s,
    List<WeatherAlert> alerts,
  ) {
    try {
      final raw = _prefs?.getString(key);

      if (raw == null) return;

      final data =
          jsonDecode(raw) as Map<String, dynamic>;

      final restored = CityBook()..cities.clear();

      for (final row in data['cities'] as List) {
        final matches = catalog.where(
          (city) => city.id == row['id'],
        );

        if (matches.isEmpty) continue;

        restored.add(
          matches.first.withName(row['name'] as String),
        );
      }

      final id = data['selected'] as String;

      if (restored.contains(id)) {
        restored.selectedId = id;
      } else if (restored.cities.isNotEmpty) {
        restored.selectedId = restored.cities.first.id;
      }

      final rules = [
        for (final a in data['alerts'] as List)
          WeatherAlert.fromJson(
            a as Map<String, dynamic>,
          ),
      ];

      final wind = WindUnit.values.byName(
        data['wind'] as String,
      );

      final rain = RainUnit.values.byName(
        data['rain'] as String,
      );

      final appearance = ThemeMode.values.byName(
        data['appearance'] as String,
      );

      book.cities
        ..clear()
        ..addAll(restored.cities);

      book.selectedId = restored.selectedId;

      alerts
        ..clear()
        ..addAll(
          rules.where((a) => book.contains(a.cityId)),
        );

      s.fahrenheit = data['fahrenheit'] == true;
      s.windUnit = wind;
      s.rainUnit = rain;
      s.appearance = appearance;
      s.severeAlerts = data['severe'] == true;
      s.rainNotifications = data['notifications'] == true;
      s.useLocation = data['location'] == true;
    } catch (error) {
      debugPrint('Cannot load local AER data: $error');
    }
  }
}