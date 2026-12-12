import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

class HourlyForecast extends StatelessWidget {
  const HourlyForecast({super.key});

  // Températures de démonstration sur 24 heures
  static const temperatures = [
    18, 19, 20, 21, 21, 20,
    20, 19, 18, 17, 16, 16,
    15, 15, 14, 14, 14, 14,
    14, 14, 15, 16, 17, 18,
  ];

  // Choix de l'icône selon l'heure
  IconData iconFor(int hour) {
    if (hour < 6 || hour >= 19) {
      return CupertinoIcons.cloud_moon;
    }

    if (hour >= 11 && hour <= 16) {
      return CupertinoIcons.sun_max;
    }

    return CupertinoIcons.cloud_sun;
  }

  @override
  Widget build(BuildContext context) {
    final scroll = ScrollConfiguration.of(context);

    return Column(
      children: [
        const Row(
          children: [
            Text(
              'Hourly forecast',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),

            Spacer(),

            Text(
              '24 hours',
              style: TextStyle(
                color: Colors.white70,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        SizedBox(
          height: 120,

          child: ScrollConfiguration(
            behavior: scroll.copyWith(
              dragDevices: {
                ...scroll.dragDevices,
                PointerDeviceKind.mouse,
              },
            ),

            child: ListView.separated(
              scrollDirection: Axis.horizontal,

              itemCount: temperatures.length,

              separatorBuilder: (_, _) =>
                  const SizedBox(width: 8),

              itemBuilder: (context, index) {
                final hour = (10 + index) % 24;

                final time = TimeOfDay(
                  hour: hour,
                  minute: 0,
                );

                final label =
                    index == 0 ? 'Now' : time.format(context);

                return Container(
                  width: 76,

                  decoration: BoxDecoration(
                    color: index == 0
                        ? Colors.white24
                        : Colors.transparent,

                    borderRadius: BorderRadius.circular(32),
                  ),

                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceEvenly,

                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      Icon(
                        iconFor(hour),
                        color: Colors.white,
                      ),

                      Text(
                        '${temperatures[index]}°',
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