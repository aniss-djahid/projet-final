import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/weather_settings.dart';
import '../widgets/hourly_forecast.dart';
import '../widgets/weather_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.settings});

  final WeatherSettings settings;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.blur_on, color: Colors.white, size: 22),
              SizedBox(width: 8),
              Text('AER', style: TextStyle(color: Colors.white, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              const Icon(Icons.near_me, color: Colors.white70, size: 14),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  settings.useLocation
                      ? 'CURRENT LOCATION · DEMO'
                      : 'SELECTED CITY',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'San Francisco',
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 5),
          WeatherDetails(settings: settings),
          const SizedBox(height: 36),
          HourlyForecast(settings: settings),
          const SizedBox(height: 28),
          const Text(
            'In the air',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          const SizedBox(height: 14),
          // Données de démonstration : 18 km/h et 2,54 mm.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _metric(CupertinoIcons.wind, 'Wind', settings.wind(18)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _metric(
                  CupertinoIcons.drop,
                  'Precipitation',
                  settings.rain(2.54),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metric(IconData icon, String title, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 19),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 19),
          ),
        ],
      ),
    );
  }
}
