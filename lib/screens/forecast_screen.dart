import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/day_forecast.dart';
import '../models/weather_settings.dart';
import '../widgets/sky_icon.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({
    super.key,
    required this.city,
    required this.settings,
  });

  final CityWeather city;
  final WeatherSettings settings;

  @override
  Widget build(BuildContext context) {
    final days = forecastFor(city);
    final temp = settings.temperature;
    final dates = MaterialLocalizations.of(context);

    const ink = Color(0xff19394f);

    return Scaffold(
      backgroundColor: ink,

      appBar: AppBar(
        title: const Text('7-day forecast'),
        backgroundColor: ink,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: 480,
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Text(
                  city.name,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 32,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Rain chance and daily temperature range',
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 18),

                for (final day in days)
                  Card(
                    color: Colors.white10,
                    elevation: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(
                            skyIcon(day.sky),
                            color: const Color(0xffffd298),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  day == days.first
                                      ? 'Today'
                                      : dates.formatMediumDate(day.date),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),

                                Text(
                                  'Rain ${day.rainChance}%',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.end,
                            children: [
                              Text(
                                'H: ${temp(day.high)}',
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                              ),

                              Text(
                                'L: ${temp(day.low)}',
                                style: const TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}