import 'city_weather.dart';
import 'demo_cities.dart';

// Exemples fictifs : on décale la courbe horaire pour la démonstration.
CityWeather sample(
  String id,
  String name,
  String region,
  int degrees,
  Sky sky,
) {
  final reference = demoCities.first;
  return CityWeather(
    id: id,
    name: name,
    region: region,
    sky: sky,
    feelsLike: degrees - 1,
    wind: 12,
    rain: sky == Sky.rain ? 4 : 0,
    hourly: [
      for (final t in reference.hourly) t - reference.temperature + degrees,
    ],
  );
}

final catalog = <CityWeather>[
  ...demoCities,
  sample('tor', 'Toronto', 'Ontario, Canada', 6, Sky.overcast),
  sample('ott', 'Ottawa', 'Ontario, Canada', 3, Sky.clear),
  sample('mtl', 'Montréal', 'Québec, Canada', 2, Sky.partlyCloudy),
  sample('van', 'Vancouver', 'British Columbia, Canada', 8, Sky.rain),
  sample('alg', 'Algiers', 'Algeria', 20, Sky.clear),
  sample('par', 'Paris', 'France', 11, Sky.rain),
  sample('sj', 'San Jose', 'California, USA', 22, Sky.clear),
  sample('sd', 'San Diego', 'California, USA', 24, Sky.clear),
  sample('tok', 'Tokyo', 'Japan', 16, Sky.partlyCloudy),
  sample('syd', 'Sydney', 'Australia', 25, Sky.clear),
];

String searchKey(String value) => value
    .trim()
    .toLowerCase()
    .replaceAll('é', 'e')
    .replaceAll('è', 'e')
    .replaceAll('ô', 'o');
