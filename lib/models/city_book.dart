import 'city_weather.dart';
import 'demo_cities.dart';

class CityBook {
  final cities = [...demoCities];
  String selectedId = demoCities.first.id;

  CityWeather get selected => cities.firstWhere(
    (city) => city.id == selectedId,
    orElse: () => demoCities.first,
  );

  bool contains(String id) => cities.any((city) => city.id == id);

  void add(CityWeather city) {
    if (!contains(city.id)) cities.add(city);
  }
}
