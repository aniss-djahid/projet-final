import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/coordinates.dart';
import '../models/weather_settings.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
    required this.cities,
    required this.settings,
    this.selected,
  });

  final List<CityWeather> cities;
  final WeatherSettings settings;
  final CityWeather? selected;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final view = TransformationController();

  late CityWeather current =
      widget.selected ?? widget.cities.first;

  String layer = 'Temperature';

  @override
  void dispose() {
    view.dispose();
    super.dispose();
  }

  String reading(CityWeather city) {
    switch (layer) {
      case 'Rain':
        return widget.settings.rain(city.rain);

      case 'Wind':
        return widget.settings.wind(city.wind);

      default:
        return widget.settings.temperature(city.temperature);
    }
  }

  Widget marker(CityWeather city, Size size) {
    final p = coordinates[city.id]!;

    final x = (p.lon + 180) / 360 * size.width;
    final y = (90 - p.lat) / 180 * size.height;

    final active = city.id == current.id;

    return Positioned(
      left: x - 11,
      top: y - 11,
      width: 22,
      height: 22,

      child: Tooltip(
        message: '${city.name} · ${reading(city)}',

        child: GestureDetector(
          behavior: HitTestBehavior.opaque,

          onTap: () => setState(() => current = city),

          child: Icon(
            Icons.circle,
            size: active ? 14 : 9,
            color: active
                ? const Color(0xffffd298)
                : Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xff19394f);
    const gold = Color(0xffffd298);

    return Scaffold(
      backgroundColor: navy,

      appBar: AppBar(
        title: const Text('Weather map'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 660,

            child: ListView(
              padding: const EdgeInsets.all(16),

              children: [
                Wrap(
                  spacing: 8,

                  children: [
                    for (final name in [
                      'Temperature',
                      'Rain',
                      'Wind',
                    ])
                      ChoiceChip(
                        label: Text(name),
                        selected: layer == name,
                        selectedColor: gold,
                        showCheckmark: false,

                        onSelected: (_) {
                          setState(() => layer = name);
                        },
                      ),
                  ],
                ),

                const SizedBox(height: 14),

                Text(
                  '${current.name} · ${reading(current)}',
                  style: const TextStyle(
                    color: gold,
                    fontSize: 22,
                  ),
                ),

                const SizedBox(height: 12),

                ClipRRect(
                  borderRadius: BorderRadius.circular(18),

                  child: AspectRatio(
                    aspectRatio: 2,

                    child: LayoutBuilder(
                      builder: (context, box) {
                        return InteractiveViewer(
                          transformationController: view,
                          maxScale: 12,

                          child: Stack(
                            fit: StackFit.expand,

                            children: [
                              const CustomPaint(
                                painter: _Continents(),
                              ),

                              for (final city in widget.cities)
                                if (city.id != current.id)
                                  marker(city, box.biggest),

                              marker(current, box.biggest),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {
                    view.value = Matrix4.identity();
                  },

                  icon: const Icon(Icons.zoom_out_map),
                  label: const Text('Reset zoom'),

                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                  ),
                ),

                const Text(
                  'Schematic map · Select a city below',
                  style: TextStyle(color: Colors.white70),
                ),

                for (final city in widget.cities)
                  ListTile(
                    selected: city.id == current.id,
                    selectedColor: gold,
                    textColor: Colors.white,
                    iconColor: Colors.white70,

                    leading: const Icon(
                      Icons.location_on_outlined,
                    ),

                    title: Text(city.name),
                    trailing: Text(reading(city)),

                    onTap: () {
                      view.value = Matrix4.identity();

                      setState(() {
                        current = city;
                      });
                    },
                  ),

                FilledButton(
                  onPressed: () {
                    Navigator.pop(context, current);
                  },

                  child: Text(
                    'View ${current.name} on Today',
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

class _Continents extends CustomPainter {
  const _Continents();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(
      const Color(0xff102c42),
      BlendMode.src,
    );

    canvas.save();

    canvas.scale(
      size.width / 360,
      size.height / 180,
    );

    final grid = Paint()
      ..color = Colors.white12
      ..strokeWidth = 0.5;

    for (double x = 0; x < 360; x += 30) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, 180),
        grid,
      );
    }

    for (double y = 0; y < 180; y += 30) {
      canvas.drawLine(
        Offset(0, y),
        Offset(360, y),
        grid,
      );
    }

    const lands = <List<double>>[
      [
        10,25,38,18,60,20,82,14,112,25,126,38,
        101,52,98,64,84,61,97,81,77,70,60,57,
        52,40,32,32,17,36
      ],
      [
        99,78,121,82,145,96,132,118,
        113,146,105,128,103,105,96,92
      ],
      [
        110,11,150,6,160,17,134,31,120,25
      ],
      [
        171,54,178,42,193,35,185,24,210,18,
        245,17,270,13,327,19,357,29,334,40,
        309,47,301,64,287,79,276,69,260,83,
        246,64,231,59,226,76,215,60,207,48,
        192,48,184,55
      ],
      [
        163,74,168,60,190,53,210,59,
        220,80,230,79,218,98,212,116,
        200,125,194,116,188,94,170,90
      ],
      [
        292,112,312,102,323,105,330,118,
        325,129,310,124,295,127
      ],
      [
        173,39,176,31,181,39,180,41
      ],
      [
        311,59,318,52,324,47,320,57
      ],
    ];

    final land = Paint()
      ..color = const Color(0xff48788b);

    for (final points in lands) {
      final path = Path()
        ..moveTo(points[0], points[1]);

      for (int i = 2; i < points.length; i += 2) {
        path.lineTo(points[i], points[i + 1]);
      }

      canvas.drawPath(path..close(), land);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_Continents oldDelegate) => false;
}