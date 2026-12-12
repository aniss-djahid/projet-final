import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/weather_settings.dart';
import 'city_skyline.dart';
import 'sky_icon.dart';

class CityCard extends StatelessWidget {
  const CityCard({
    super.key,
    required this.city,
    required this.settings,
    required this.selected,
    required this.onTap,
  });
  final CityWeather city;
  final WeatherSettings settings;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final temp = settings.temperature;
    const gold = Color(0xFFFFD298);
    const light = TextStyle(color: Colors.white, fontSize: 13);
    final radius = BorderRadius.circular(20);

    return Semantics(
      selected: selected,
      button: true,
      hint: 'View on Today',
      child: ClipRRect(
        borderRadius: radius,
        child: CustomPaint(
          painter: CitySkyline(city.id),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 15),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: selected ? gold : Colors.white24,
                    width: selected ? 1.6 : 1,
                  ),
                  borderRadius: radius,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  if (selected) ...[
                                    const Icon(
                                      CupertinoIcons.checkmark_circle_fill,
                                      color: gold,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 5),
                                  ],
                                  Expanded(
                                    child: Text(
                                      selected
                                          ? 'SELECTED CITY'
                                          : city.region.toUpperCase(),
                                      style: TextStyle(
                                        color: selected ? gold : Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                        letterSpacing: 1.1,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  city.name,
                                  style: const TextStyle(
                                    fontFamily: 'Georgia',
                                    color: Colors.white,
                                    fontSize: 28,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        SizedBox(
                          width: 79,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.topRight,
                            child: Text(
                              temp(city.temperature),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: FontWeight.w300,
                                height: 1.06,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 27),
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              skyIcon(city.sky),
                              size: 19,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 6),
                            Flexible(child: Text(city.condition, style: light)),
                          ],
                        ),
                        Text(
                          'H: ${temp(city.high)}   L: ${temp(city.low)}',
                          style: light,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
