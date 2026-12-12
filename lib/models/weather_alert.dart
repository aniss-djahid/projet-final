import 'city_weather.dart';

class WeatherAlert {
  const WeatherAlert(
    this.cityId,
    this.level,
    this.above,
  );

  final String cityId;
  final double level;
  final bool above;

  bool matches(CityWeather city) {
    return city.id == cityId &&
        (above ? city.high >= level : city.low <= level);
  }

  Map<String, dynamic> toJson() {
    return {
      'city': cityId,
      'level': level,
      'above': above,
    };
  }

  factory WeatherAlert.fromJson(Map<String, dynamic> data) {
    return WeatherAlert(
      data['city'] as String,
      (data['level'] as num).toDouble(),
      data['above'] as bool,
    );
  }
}