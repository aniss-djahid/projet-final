import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/city_weather.dart';

// Réutilisé pour les cartes, la météo du jour et les prévisions.
IconData skyIcon(Sky sky) => switch (sky) {
  Sky.partlyCloudy => CupertinoIcons.cloud_sun,
  Sky.rain => CupertinoIcons.cloud_rain,
  Sky.overcast => CupertinoIcons.cloud,
  Sky.clear => CupertinoIcons.sun_max,
  Sky.night => CupertinoIcons.moon_stars,
};
