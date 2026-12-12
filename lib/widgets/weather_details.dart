import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/weather_settings.dart';
import 'sky_icon.dart';

class WeatherDetails extends StatelessWidget {
  const WeatherDetails({super.key, required this.settings, required this.city});

  final WeatherSettings settings;
  final CityWeather city;

  @override
  Widget build(BuildContext context) {
    final temp = settings.temperature;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          MaterialLocalizations.of(context).formatFullDate(DateTime.now()),
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            // On limite le grand nombre à l'espace restant sur un petit écran.
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    temp(city.temperature),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 100,
                      fontWeight: FontWeight.w200,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'H: ${temp(city.high)}',
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  'L: ${temp(city.low)}',
                  style: const TextStyle(color: Colors.white70, fontSize: 18),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Icon(skyIcon(city.sky), color: Colors.white, size: 26),
            Text(
              city.condition,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            Text(
              'Feels like ${temp(city.feelsLike)}',
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ],
    );
  }
}
