import 'city_weather.dart';

class DayForecast {
  const DayForecast(
    this.date,
    this.high,
    this.low,
    this.sky,
    this.rainChance,
  );

  final DateTime date;
  final int high;
  final int low;
  final Sky sky;
  final int? rainChance;
}

List<DayForecast> forecastFor(CityWeather city) {
  final report = city.report;

  // Prévisions récupérées depuis l'API
  if (report != null) {
    return [
      for (final day in report.days)
        DayForecast(
          DateTime.parse(day.date),
          day.high.round(),
          day.low.round(),
          skyFromCode(day.code, true),
          day.rainChance,
        ),
    ];
  }

  // Prévisions de démonstration
  const changes = [0, 2, 1, -2, -1, 3, 2];

  const skies = [
    Sky.clear,
    Sky.partlyCloudy,
    Sky.overcast,
    Sky.rain,
    Sky.overcast,
    Sky.clear,
    Sky.partlyCloudy,
  ];

  final now = DateTime.now();

  return List.generate(7, (i) {
    final sky = i == 0 ? city.sky : skies[i];

    return DayForecast(
      DateTime(now.year, now.month, now.day + i),
      city.high + changes[i],
      city.low + changes[i],
      sky,
      sky == Sky.rain
          ? 85
          : (sky == Sky.clear ? 5 : 30),
    );
  });
}