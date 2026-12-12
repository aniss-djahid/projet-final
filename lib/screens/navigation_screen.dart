import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/demo_cities.dart';
import '../models/weather_settings.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'settings_screen.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int selectedIndex = 0;
  final settings = WeatherSettings();
  CityWeather selectedCity = demoCities.first;

  @override
  void dispose() {
    settings.dispose();
    super.dispose();
  }

  void selectTab(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, child) {
        final night =
            settings.appearance == ThemeMode.dark ||
            (settings.appearance == ThemeMode.system &&
                MediaQuery.platformBrightnessOf(context) == Brightness.dark);
        final base = night ? const Color(0xFF0B1B30) : const Color(0xFF19394F);
        final top = night ? const Color(0xFF172A49) : const Color(0xFF2C526E);
        final middle = night
            ? const Color(0xFF223957)
            : const Color(0xFF406B84);

        return Scaffold(
          backgroundColor: base,
          body: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [top, middle, base],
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
                        key: ValueKey('home-${selectedCity.id}'),
                        settings: settings,
                        city: selectedCity,
                      ),
                      SettingsScreen(
                        settings: settings,
                        onClose: () => selectTab(0),
                      ),
                      FavoritesScreen(
                        cities: demoCities,
                        selected: selectedCity,
                        settings: settings,
                        onSelect: (city) => setState(() {
                          selectedCity = city;
                          selectedIndex = 0;
                        }),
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
                selectedItemColor: const Color(0xFFFFD298),
                unselectedItemColor: Colors.white70,
                elevation: 0,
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
