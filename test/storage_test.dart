import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meteo_app/models/city_book.dart';
import 'package:meteo_app/models/weather_settings.dart';
import 'package:meteo_app/models/weather_alert.dart';
import 'package:meteo_app/services/local_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Restauration des favoris, préférences et alertes',
    () async {
      SharedPreferences.setMockInitialValues({});

      await LocalStore.init();

      addTearDown(() async {
        SharedPreferences.setMockInitialValues({});

        await LocalStore.init();
      });

      final settings = WeatherSettings()
        ..fahrenheit = true;

      final book = CityBook()
        ..rename('nyc', 'Maison')
        ..selectedId = 'nyc'
        ..remove('ldn');

      await LocalStore.save(
        book,
        settings,
        [
          const WeatherAlert('nyc', 20, true),
        ],
      );

      final restored = CityBook();
      final units = WeatherSettings();
      final alerts = <WeatherAlert>[];

      LocalStore.restore(
        restored,
        units,
        alerts,
      );

      expect(restored.selected.id, 'nyc');
      expect(restored.selected.name, 'Maison');
      expect(restored.contains('ldn'), isFalse);

      expect(alerts.single.cityId, 'nyc');
      expect(units.fahrenheit, isTrue);
      expect(alerts.single.level, 20);

      settings.dispose();
      units.dispose();
    },
  );
}