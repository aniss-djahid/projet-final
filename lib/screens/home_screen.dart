import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/weather_settings.dart';
import '../widgets/hourly_forecast.dart';
import '../widgets/weather_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onForecast,
    required this.onAlerts,
    this.activeCount = 0,
    required this.settings,
    required this.city,
  });

  final VoidCallback onForecast;
  final VoidCallback onAlerts;
  final int activeCount;
  final WeatherSettings settings;
  final CityWeather city;

  @override
  Widget build(BuildContext context) {
    const bell = Icon(
      Icons.notifications_none_rounded,
      color: Colors.white,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              const Icon(
                Icons.blur_on,
                color: Colors.white,
                size: 22,
              ),

              const SizedBox(width: 8),

              const Text(
                'AER',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),

              const Spacer(),

              IconButton(
                onPressed: onAlerts,
                tooltip: 'Weather alerts',
                icon: activeCount == 0
                    ? bell
                    : Badge.count(
                        count: activeCount,
                        child: bell,
                      ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              const Icon(
                Icons.near_me,
                color: Colors.white70,
                size: 14,
              ),

              const SizedBox(width: 5),

              Expanded(
                child: Text(
                  settings.useLocation && city.id == 'sf'
                      ? 'CURRENT LOCATION · DEMO'
                      : 'SELECTED CITY',

                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            city.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.w300,
            ),
          ),

          const SizedBox(height: 5),

          WeatherDetails(
            settings: settings,
            city: city,
          ),

          const SizedBox(height: 36),

          HourlyForecast(
            settings: settings,
            city: city,
          ),

          Align(
            alignment: Alignment.centerLeft,

            child: TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xffffd298),
              ),
              onPressed: onForecast,
              icon: const Icon(Icons.calendar_month_outlined),
              label: const Text('7-day forecast'),
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'In the air',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Expanded(
                child: _metric(
                  CupertinoIcons.wind,
                  'Wind',
                  settings.wind(city.wind),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _metric(
                  CupertinoIcons.drop,
                  'Precipitation',
                  settings.rain(city.rain),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metric(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),

      padding: const EdgeInsets.all(14),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(
            icon,
            color: Colors.white70,
            size: 19,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
            ),
          ),
        ],
      ),
    );
  }
}