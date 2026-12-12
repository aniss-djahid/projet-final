// Données fictives pour la maquette. Les températures restent en °C.
enum Sky { partlyCloudy, rain, overcast, clear, night }

class CityWeather {
  const CityWeather({
    required this.id,
    required this.name,
    required this.region,
    required this.sky,
    required this.feelsLike,
    required this.wind,
    required this.rain,
    required this.hourly,
  });

  final String id;
  final String name;
  final String region;
  final Sky sky;
  final int feelsLike;
  final double wind; // km/h
  final double rain; // mm
  final List<int> hourly;

  // La carte et l'accueil lisent la même série de 24 valeurs.
  int get temperature => hourly.first;
  int get high => hourly.reduce((a, b) => a > b ? a : b);
  int get low => hourly.reduce((a, b) => a < b ? a : b);

  String get condition => switch (sky) {
    Sky.partlyCloudy => 'Partly cloudy',
    Sky.rain => 'Light rain',
    Sky.overcast => 'Cloudy',
    Sky.clear => 'Clear',
    Sky.night => 'Clear night',
  };

  // Chaque série de démonstration commence à 10 h, heure locale.
  Sky skyAt(int index) {
    if (index == 0) return sky;
    final hour = (10 + index) % 24;
    if (sky == Sky.rain && index < 5) return Sky.rain;
    if (hour < 6 || hour >= 19) return Sky.night;
    if (sky == Sky.overcast || sky == Sky.rain) return Sky.overcast;
    return hour <= 16 ? Sky.clear : Sky.partlyCloudy;
  }
}
