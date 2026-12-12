import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/city_book.dart';
import '../models/city_weather.dart';
import '../models/weather_settings.dart';
import '../models/weather_alert.dart';

import '../widgets/edit_favorite.dart';
import '../services/local_store.dart';

import 'alerts_screen.dart';
import 'favorites_screen.dart';
import 'forecast_screen.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'search_screen.dart';
import 'settings_screen.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() =>
      _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int selectedIndex = 0;

  final settings = WeatherSettings();
  final book = CityBook();
  final alerts = <WeatherAlert>[];

  @override
  void initState() {
    super.initState();

    LocalStore.restore(book, settings, alerts);

    settings.addListener(save);
  }

  void save() {
    LocalStore.save(book, settings, alerts);
  }

  @override
  void dispose() {
    settings.removeListener(save);
    settings.dispose();

    super.dispose();
  }

  void selectTab(int index) {
    FocusManager.instance.primaryFocus?.unfocus();

    setState(() {
      selectedIndex = index;
    });
  }

  void selectCity(CityWeather city) {
    setState(() {
      book.selectedId = city.id;
      selectedIndex = 0;
    });

    save();
  }

  Future<void> addCity() async {
    final city = await Navigator.push<CityWeather>(
      context,

      MaterialPageRoute(
        builder: (_) => SearchScreen(
          book: book,
          settings: settings,
        ),
      ),
    );

    if (!mounted || city == null) return;

    setState(() {
      book.add(city);
      book.selectedId = city.id;
    });

    save();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${city.name} added to Locations'),
      ),
    );
  }

  Future<void> editCity(CityWeather city) async {
    final result = await editFavorite(context, city);

    if (!mounted || result == null) return;

    setState(() {
      if (result.isEmpty) {
        book.remove(city.id);

        alerts.removeWhere(
          (a) => a.cityId == city.id,
        );
      } else {
        book.rename(city.id, result);
      }
    });

    save();
  }

  void forecast() {
    Navigator.push<void>(
      context,

      MaterialPageRoute(
        builder: (_) => ForecastScreen(
          city: book.selected,
          settings: settings,
        ),
      ),
    );
  }

  Future<void> showMap() async {
    if (book.cities.isEmpty) return;

    FocusManager.instance.primaryFocus?.unfocus();

    final city = await Navigator.push<CityWeather>(
      context,

      MaterialPageRoute(
        builder: (_) => MapScreen(
          cities: book.cities,
          selected: book.selected,
          settings: settings,
        ),
      ),
    );

    if (mounted && city != null) {
      selectCity(city);
    }
  }

  void showAlerts() {
    Navigator.push<void>(
      context,

      MaterialPageRoute(
        builder: (_) => AlertsScreen(
          cities: book.cities,
          selectedId: book.selectedId,
          settings: settings,
          alerts: alerts,

          onChanged: () {
            setState(() {});

            save();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,

      builder: (context, child) {
        final night =
            settings.appearance == ThemeMode.dark ||
            (settings.appearance == ThemeMode.system &&
                MediaQuery.platformBrightnessOf(context) ==
                    Brightness.dark);

        final base = night
            ? const Color(0xff0b1b30)
            : const Color(0xff19394f);

        final top = night
            ? const Color(0xff172a49)
            : const Color(0xff2c526e);

        final mid = night
            ? const Color(0xff223957)
            : const Color(0xff406b84);

        return Scaffold(
          backgroundColor: base,

          body: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [top, mid, base],
              ),
            ),

            child: SafeArea(
              child: Align(
                alignment: Alignment.topCenter,

                child: SizedBox(
                  width: 480,

                  child: IndexedStack(
                    sizing: StackFit.expand,
                    index: selectedIndex,

                    children: [
                      HomeScreen(
                        key: ValueKey(
                          'home-${book.selected.id}',
                        ),

                        settings: settings,
                        city: book.selected,
                        onForecast: forecast,
                        onAlerts: showAlerts,

                        activeCount: alerts
                            .where(
                              (a) => book.cities.any(a.matches),
                            )
                            .length,
                      ),

                      SettingsScreen(
                        settings: settings,
                        onClose: () => selectTab(0),
                      ),

                      FavoritesScreen(
                        cities: book.cities,
                        selected: book.selected,
                        settings: settings,
                        onSelect: selectCity,
                        onAdd: addCity,
                        onEdit: editCity,
                        onMap: showMap,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          bottomNavigationBar: Center(
            heightFactor: 1,

            child: SizedBox(
              width: 480,

              child: BottomNavigationBar(
                currentIndex: selectedIndex,
                onTap: selectTab,
                type: BottomNavigationBarType.fixed,
                backgroundColor: base,
                elevation: 0,

                selectedItemColor: const Color(0xffffd298),
                unselectedItemColor: Colors.white70,

                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(CupertinoIcons.cloud_sun),
                    label: 'Today',
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(CupertinoIcons.gear),
                    label: 'Settings',
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(CupertinoIcons.placemark),
                    label: 'Locations',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}