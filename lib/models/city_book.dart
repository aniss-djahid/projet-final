import 'city_weather.dart';
import 'demo_cities.dart';

class CityBook {
  final cities = [...demoCities];
  String selectedId = demoCities.first.id;

  CityWeather get selected => cities.firstWhere(
    (city) => city.id == selectedId,
    orElse: () => demoCities.first,
  );

  bool contains(String id) {
    return cities.any((city) => city.id == id);
  }

  void add(CityWeather city) {
    if (!contains(city.id)) {
      cities.add(city);
    }
  }

  void rename(String id, String label) {
    final i = cities.indexWhere((c) => c.id == id);
    final name = label.trim();

    if (i < 0 || name.isEmpty) return;

    cities[i] = cities[i].withName(name);
  }

  void remove(String id) {
    cities.removeWhere((c) => c.id == id);

    if (selectedId == id) {
      selectedId = cities.isEmpty
          ? demoCities.first.id
          : cities.first.id;
    }
  }
}