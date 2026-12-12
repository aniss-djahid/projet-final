import 'weather_report.dart';

enum Sky {
  partlyCloudy,
  rain,
  overcast,
  clear,
  night,
  cloudyNight,
  fog,
  snow,
  storm,
  unknown,
}

Sky skyFromCode(int code, bool isDay) {
  return switch (code) {
    0 => isDay ? Sky.clear : Sky.night,
    1 || 2 => isDay ? Sky.partlyCloudy : Sky.cloudyNight,
    3 => Sky.overcast,
    45 || 48 => Sky.fog,
    >= 51 && <= 67 || 80 || 81 || 82 => Sky.rain,
    >= 71 && <= 77 || 85 || 86 => Sky.snow,
    95 || 96 || 99 => Sky.storm,
    _ => Sky.unknown,
  };
}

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
    this.report,
  });

  final String id;
  final String name;
  final String region;
  final Sky sky;
  final int feelsLike;
  final double wind;
  final double rain;
  final List<int> hourly;
  final WeatherReport? report;

  int get temperature => hourly.first;

  int get high => hourly.reduce(
    (a, b) => a > b ? a : b,
  );

  int get low => hourly.reduce(
    (a, b) => a < b ? a : b,
  );

  String get condition => switch (sky) {
    Sky.partlyCloudy => 'Partly cloudy',
    Sky.rain => report == null ? 'Light rain' : 'Rain',
    Sky.overcast => 'Cloudy',
    Sky.clear => 'Clear',
    Sky.night => 'Clear night',
    Sky.cloudyNight => 'Partly cloudy night',
    Sky.fog => 'Fog',
    Sky.snow => 'Snow',
    Sky.storm => 'Thunderstorm',
    Sky.unknown => 'Unknown',
  };

  Sky skyAt(int index) {
    final hour = report?.hours[index];

    if (hour != null) {
      return skyFromCode(hour.code, hour.isDay);
    }

    if (index == 0) return sky;

    final time = (10 + index) % 24;

    if (sky == Sky.rain && index < 5) {
      return Sky.rain;
    }

    if (time < 6 || time >= 19) {
      return Sky.night;
    }

    if (sky == Sky.overcast || sky == Sky.rain) {
      return Sky.overcast;
    }

    return time <= 16
        ? Sky.clear
        : Sky.partlyCloudy;
  }

  // Mise à jour des données météo de la ville
  CityWeather withReport(WeatherReport data) {
    if (data.cityId != id ||
        data.hours.length != 24 ||
        data.days.length != 7) {
      throw const FormatException('Invalid forecast');
    }

    return CityWeather(
      id: id,
      name: name,
      region: region,
      sky: skyFromCode(
        data.current.code,
        data.current.isDay,
      ),
      feelsLike: data.feelsLike.round(),
      wind: data.wind,
      rain: data.precipitation,
      hourly: [
        for (final h in data.hours)
          h.temperature.round(),
      ],
      report: data,
    );
  }

  CityWeather withName(String label) => CityWeather(
    id: id,
    name: label,
    region: region,
    sky: sky,
    feelsLike: feelsLike,
    wind: wind,
    rain: rain,
    hourly: hourly,
    report: report,
  );
}