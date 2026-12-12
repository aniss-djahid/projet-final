import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/weather_settings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.settings,
    required this.onClose,
  });

  final WeatherSettings settings;
  final VoidCallback onClose;

  static const gold = Color(0xFFFFD298);
  static const navy = Color(0xFF18374D);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              const Icon(
                Icons.blur_on,
                size: 20,
                color: Colors.white,
              ),

              const SizedBox(width: 7),

              const Text(
                'AER',
                style: TextStyle(
                  color: Colors.white,
                  letterSpacing: 1.4,
                ),
              ),

              const Spacer(),

              IconButton(
                tooltip: 'Back to Today',
                onPressed: onClose,

                icon: const Icon(
                  CupertinoIcons.xmark,
                  size: 19,
                  color: Colors.white,
                ),

                style: IconButton.styleFrom(
                  backgroundColor: Colors.white10,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          const Text(
            'MAKE IT YOURS',
            style: _caption,
          ),

          const Text(
            'Settings',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Georgia',
              fontSize: 38,
            ),
          ),

          _section('UNITS & DISPLAY', [
            _row(
              CupertinoIcons.thermometer,
              'Temperature',
              _temperatureButtons(),
            ),

            _menu(
              CupertinoIcons.wind,
              'Wind speed',
              settings.windUnit,

              const {
                WindUnit.kmh: 'km/h',
                WindUnit.mph: 'mph',
                WindUnit.ms: 'm/s',
              },

              (value) => settings.windUnit = value,
            ),

            _menu(
              CupertinoIcons.drop,
              'Precipitation',
              settings.rainUnit,

              const {
                RainUnit.mm: 'mm',
                RainUnit.inches: 'in',
              },

              (value) => settings.rainUnit = value,
            ),

            _menu(
              CupertinoIcons.circle_lefthalf_fill,
              'Appearance',
              settings.appearance,

              const {
                ThemeMode.system: 'System',
                ThemeMode.light: 'Light',
                ThemeMode.dark: 'Dark',
              },

              (value) => settings.appearance = value,
            ),
          ]),

          _section('STAY IN THE KNOW', [
            _toggle(
              CupertinoIcons.exclamationmark_triangle,
              'Severe weather alerts',
              settings.severeAlerts,
              (value) => settings.severeAlerts = value,
            ),

            _toggle(
              CupertinoIcons.cloud_rain,
              'Rain notifications',
              settings.rainNotifications,
              (value) => settings.rainNotifications = value,
            ),

            _toggle(
              CupertinoIcons.location,
              'Use current location',
              settings.useLocation,
              (value) => settings.useLocation = value,
            ),
          ]),

          _section('ABOUT AER', [
            _info(
              context,
              CupertinoIcons.lock,
              'Privacy & permissions',
              'Preferences are saved in this browser. No GPS access or push notifications.',
            ),

            _info(
              context,
              CupertinoIcons.question_circle,
              'Help & feedback',
              'Choose your units here, then open Today to see the changes. Swipe the hourly forecast to see all 24 hours.',
            ),
          ]),

          const SizedBox(height: 18),

          const Center(
            child: Text(
              'AER   ·   Demo data   ·   Saved locally',
              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const _caption = TextStyle(
    color: Colors.white70,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.1,
  );

  Widget _section(String title, List<Widget> rows) {
    return Padding(
      padding: const EdgeInsets.only(top: 22),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(title, style: _caption),

          const SizedBox(height: 8),

          Material(
            color: Colors.white10,
            clipBehavior: Clip.antiAlias,
            borderRadius: BorderRadius.circular(18),

            child: Column(
              children: [
                for (int i = 0; i < rows.length; i++) ...[
                  if (i > 0)
                    const Divider(
                      height: 1,
                      indent: 46,
                      color: Colors.white12,
                    ),

                  rows[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(
    IconData icon,
    String label,
    Widget control,
  ) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 3,
        ),

        child: Row(
          children: [
            Icon(
              icon,
              size: 19,
              color: Colors.white70,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                label,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
            ),

            const SizedBox(width: 6),

            control,
          ],
        ),
      ),
    );
  }

  Widget _temperatureButtons() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          for (final isF in [false, true])
            Semantics(
              selected: settings.fahrenheit == isF,

              child: TextButton(
                onPressed: () {
                  settings.update(
                    () => settings.fahrenheit = isF,
                  );
                },

                style: TextButton.styleFrom(
                  minimumSize: const Size(46, 38),

                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                  ),

                  tapTargetSize:
                      MaterialTapTargetSize.shrinkWrap,

                  foregroundColor:
                      settings.fahrenheit == isF
                          ? navy
                          : Colors.white,

                  backgroundColor:
                      settings.fahrenheit == isF
                          ? gold
                          : Colors.transparent,
                ),

                child: Text(isF ? '°F' : '°C'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _menu<T>(
    IconData icon,
    String label,
    T current,
    Map<T, String> values,
    ValueChanged<T> select,
  ) {
    return PopupMenuButton<T>(
      tooltip: label,
      initialValue: current,

      onSelected: (value) {
        settings.update(() => select(value));
      },

      itemBuilder: (_) => [
        for (final entry in values.entries)
          PopupMenuItem(
            value: entry.key,
            child: Text(entry.value),
          ),
      ],

      child: _row(
        icon,
        label,

        Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            Text(
              values[current]!,
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),

            const Icon(
              Icons.chevron_right,
              size: 19,
              color: Colors.white70,
            ),
          ],
        ),
      ),
    );
  }

  Widget _toggle(
    IconData icon,
    String label,
    bool value,
    ValueChanged<bool> select,
  ) {
    return MergeSemantics(
      child: _row(
        icon,
        label,

        Switch(
          key: ValueKey(label),
          value: value,
          activeThumbColor: navy,
          activeTrackColor: gold,

          onChanged: (next) {
            settings.update(() => select(next));
          },
        ),
      ),
    );
  }

  Widget _info(
    BuildContext context,
    IconData icon,
    String title,
    String text,
  ) {
    return InkWell(
      onTap: () => showDialog<void>(
        context: context,

        builder: (dialogContext) => AlertDialog(
          title: Text(title),
          content: Text(text),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text('OK'),
            ),
          ],
        ),
      ),

      child: _row(
        icon,
        title,

        const Icon(
          Icons.chevron_right,
          size: 19,
          color: Colors.white70,
        ),
      ),
    );
  }
}