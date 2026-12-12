typedef HourWeather = ({
  String time,
  double temperature,
  int code,
  bool isDay,
});

typedef DayWeather = ({
  String date,
  double low,
  double high,
  int code,
  int? rainChance,
});

class WeatherReport {
  const WeatherReport({
    required this.cityId,
    required this.current,
    required this.feelsLike,
    required this.wind,
    required this.precipitation,
    required this.hours,
    required this.days,
  });

  final String cityId;
  final HourWeather current;
  final double feelsLike;
  final double wind;
  final double precipitation;

  final List<HourWeather> hours;
  final List<DayWeather> days;

  // Conversion des données JSON en objets Dart
  factory WeatherReport.fromJson(
    String cityId,
    Map<String, dynamic> data,
  ) {
    final now = data['current'] as Map<String, dynamic>;

    final hourly = data['hourly'] as Map<String, dynamic>;

    final daily = data['daily'] as Map<String, dynamic>;

    final time = now['time'] as String;

    final times = hourly['time'] as List;
    final dates = daily['time'] as List;

    // Recherche de l'heure actuelle de la ville
    final start = times.indexOf(
      '${time.split(':').first}:00',
    );

    if (start < 0 ||
        start + 24 > times.length ||
        dates.length < 7) {
      throw const FormatException('Incomplete forecast');
    }

    final current = (
      time: time,
      temperature:
          (now['temperature_2m'] as num).toDouble(),
      code: now['weather_code'] as int,
      isDay: now['is_day'] == 1,
    );

    // Prévisions des 24 heures
    final hours = <HourWeather>[current];

    for (int i = start + 1; i < start + 24; i++) {
      hours.add((
        time: times[i] as String,

        temperature:
            (hourly['temperature_2m'][i] as num).toDouble(),

        code: hourly['weather_code'][i] as int,

        isDay: hourly['is_day'][i] == 1,
      ));
    }

    // Prévisions des 7 jours
    final days = <DayWeather>[];

    final probabilities =
        daily['precipitation_probability_max'] as List?;

    for (int i = 0; i < 7; i++) {
      days.add((
        date: dates[i] as String,

        low: (daily['temperature_2m_min'][i] as num)
            .toDouble(),

        high: (daily['temperature_2m_max'][i] as num)
            .toDouble(),

        code: daily['weather_code'][i] as int,

        rainChance: (probabilities?[i] as num?)?.round(),
      ));
    }

    return WeatherReport(
      cityId: cityId,

      current: current,

      feelsLike:
          (now['apparent_temperature'] as num).toDouble(),

      wind:
          (now['wind_speed_10m'] as num).toDouble(),

      precipitation:
          (now['precipitation'] as num).toDouble(),

      hours: hours,
      days: days,
    );
  }
}