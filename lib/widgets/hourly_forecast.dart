import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/weather_settings.dart';
import 'sky_icon.dart';

class HourlyForecast extends StatelessWidget {
  const HourlyForecast({super.key, required this.settings, required this.city});

  final WeatherSettings settings;
  final CityWeather city;

  @override
  Widget build(BuildContext context) {
    final scroll = ScrollConfiguration.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 6,
          children: [
            Text(
              'Hourly forecast',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            Text('24 hours', style: TextStyle(color: Colors.white70)),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 120,
          child: ScrollConfiguration(
            behavior: scroll.copyWith(
              dragDevices: {...scroll.dragDevices, PointerDeviceKind.mouse},
            ),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: city.hourly.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final hour = (10 + index) % 24;
                final time = TimeOfDay(hour: hour, minute: 0);
                final label = index == 0 ? 'Now' : time.format(context);
                return Container(
                  width: 76,
                  decoration: BoxDecoration(
                    color: index == 0 ? Colors.white24 : Colors.transparent,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ),
                      Icon(skyIcon(city.skyAt(index)), color: Colors.white),
                      Text(
                        settings.temperature(city.hourly[index]),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
