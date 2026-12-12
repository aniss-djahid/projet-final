import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/city_weather.dart';

IconData skyIcon(Sky sky) => switch (sky) {
  Sky.partlyCloudy => CupertinoIcons.cloud_sun,
  Sky.rain => CupertinoIcons.cloud_rain,
  Sky.overcast => CupertinoIcons.cloud,
  Sky.clear => CupertinoIcons.sun_max,
  Sky.night => CupertinoIcons.moon_stars,
  Sky.cloudyNight => CupertinoIcons.cloud_moon,
  Sky.fog => CupertinoIcons.cloud_fog,
  Sky.snow => CupertinoIcons.snow,
  Sky.storm => CupertinoIcons.cloud_bolt,
  Sky.unknown => Icons.help_outline,
};