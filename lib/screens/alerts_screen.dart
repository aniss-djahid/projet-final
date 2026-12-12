import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/weather_alert.dart';
import '../models/weather_settings.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({
    super.key,
    required this.cities,
    this.selectedId,
    required this.settings,
    required this.alerts,
    required this.onChanged,
  });

  final List<CityWeather> cities;
  final String? selectedId;
  final WeatherSettings settings;
  final List<WeatherAlert> alerts;
  final VoidCallback onChanged;

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String get unit => widget.settings.fahrenheit ? '°F' : '°C';

  String display(double c) {
    final value = widget.settings.fahrenheit
        ? c * 9 / 5 + 32
        : c;

    return value.toStringAsFixed(1).replaceFirst(
      RegExp(r'\.0$'),
      '',
    );
  }

  Future<void> edit([WeatherAlert? old]) async {
    if (widget.cities.isEmpty) return;

    final form = GlobalKey<FormState>();

    final selected = widget.cities.firstWhere(
      (c) => c.id == widget.selectedId,
      orElse: () => widget.cities.first,
    );

    String cityId = old?.cityId ?? selected.id;
    bool above = old?.above ?? true;
    String input = old == null ? '' : display(old.level);

    double? inCelsius(String text) {
      if (old != null && text == display(old.level)) {
        return old.level;
      }

      final n = double.tryParse(
        text.trim().replaceAll(',', '.'),
      );

      if (n == null || !n.isFinite) return null;

      return widget.settings.fahrenheit
          ? (n - 32) * 5 / 9
          : n;
    }

    final result = await showDialog<WeatherAlert>(
      context: context,

      builder: (dialog) => AlertDialog(
        title: Text(
          old == null ? 'New alert' : 'Edit alert',
        ),

        content: SingleChildScrollView(
          child: Form(
            key: form,

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                DropdownButtonFormField<String>(
                  initialValue: cityId,
                  isExpanded: true,

                  decoration: const InputDecoration(
                    labelText: 'City',
                  ),

                  items: [
                    for (final city in widget.cities)
                      DropdownMenuItem(
                        value: city.id,
                        child: Text(
                          city.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],

                  onChanged: (v) => cityId = v!,
                ),

                DropdownButtonFormField<bool>(
                  initialValue: above,
                  isExpanded: true,

                  decoration: const InputDecoration(
                    labelText: 'Trigger condition',
                  ),

                  items: const [
                    DropdownMenuItem(
                      value: true,
                      child: Text('At or above'),
                    ),

                    DropdownMenuItem(
                      value: false,
                      child: Text('At or below'),
                    ),
                  ],

                  onChanged: (v) => above = v!,
                ),

                TextFormField(
                  initialValue: input,

                  decoration: InputDecoration(
                    labelText: 'Temperature ($unit)',
                  ),

                  keyboardType:
                      const TextInputType.numberWithOptions(
                    signed: true,
                    decimal: true,
                  ),

                  onChanged: (v) => input = v,

                  validator: (v) {
                    final c = inCelsius(v ?? '');

                    if (c == null || c < -100 || c > 70) {
                      return widget.settings.fahrenheit
                          ? 'Enter -148 to 158 °F'
                          : 'Enter -100 to 70 °C';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
        ),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: const Text('Cancel'),
          ),

          FilledButton(
            onPressed: () {
              if (form.currentState!.validate()) {
                Navigator.pop(
                  dialog,
                  WeatherAlert(
                    cityId,
                    inCelsius(input)!,
                    above,
                  ),
                );
              }
            },

            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result == null || !mounted) return;

    setState(() {
      if (old == null) {
        widget.alerts.add(result);
      } else {
        widget.alerts[widget.alerts.indexOf(old)] = result;
      }
    });

    widget.onChanged();
  }

  Future<void> remove(WeatherAlert item) async {
    final ok = await showDialog<bool>(
      context: context,

      builder: (dialog) => AlertDialog(
        title: const Text('Delete this alert?'),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Cancel'),
          ),

          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (ok != true || !mounted) return;

    setState(() {
      widget.alerts.remove(item);
    });

    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xff19394f);

    return Scaffold(
      backgroundColor: navy,

      appBar: AppBar(
        title: const Text('Weather alerts'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,

          child: SizedBox(
            width: 480,

            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                const Text(
                  'Alerts use the 24-hour forecast and appear in this app.',
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 16),

                if (widget.cities.isEmpty)
                  const Text(
                    'Add a city in Locations first.',
                    style: TextStyle(color: Colors.white),
                  )

                else
                  FilledButton.icon(
                    onPressed: () => edit(),
                    icon: const Icon(Icons.add),
                    label: const Text('New alert'),
                  ),

                const SizedBox(height: 14),

                for (final item in widget.alerts)
                  alertCard(item),

                if (widget.alerts.isEmpty)
                  const Center(
                    child: Text(
                      'No alerts yet',
                      style: TextStyle(
                        color: Colors.white70,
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

  Widget alertCard(WeatherAlert alert) {
    final city = widget.cities.firstWhere(
      (c) => c.id == alert.cityId,
    );

    final active = alert.matches(city);

    return Card(
      color: Colors.white10,
      elevation: 0,

      child: Padding(
        padding: const EdgeInsets.all(14),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              city.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),

            Text(
              '${alert.above ? "At or above" : "At or below"} ${display(alert.level)}$unit',
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),

            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,

              children: [
                Text(
                  active ? 'Threshold reached' : 'Not reached',

                  style: TextStyle(
                    color: active
                        ? const Color(0xffffd298)
                        : Colors.white70,
                  ),
                ),

                IconButton(
                  tooltip: 'Edit alert',
                  onPressed: () => edit(alert),
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: Colors.white,
                  ),
                ),

                IconButton(
                  tooltip: 'Delete alert',
                  onPressed: () => remove(alert),
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}