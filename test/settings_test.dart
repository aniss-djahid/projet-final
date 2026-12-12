import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/main.dart';
import 'package:meteo_app/models/weather_settings.dart';
import 'package:meteo_app/widgets/hourly_forecast.dart';
import 'package:meteo_app/widgets/weather_details.dart';

void main() {
  test('Conversions des valeurs de départ', () {
    final settings = WeatherSettings();
    addTearDown(settings.dispose);
    expect(settings.temperature(18), '18°');
    settings.fahrenheit = true;
    expect(settings.temperature(0), '32°');
    expect(settings.temperature(-40), '-40°');
    settings.windUnit = WindUnit.mph;
    expect(settings.wind(18), '11.2 mph');
    settings.windUnit = WindUnit.ms;
    expect(settings.wind(18), '5.0 m/s');
    settings.rainUnit = RainUnit.inches;
    expect(settings.rain(2.54), '0.10 in');
  });

  testWidgets('Les unités se répercutent sur Today et Locations', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    Future<void> tap(String text) async {
      final target = find.text(text);
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tap('Settings');
    await tap('°F');
    await tap('Wind speed');
    await tap('mph');
    await tap('Precipitation');
    await tap('in');
    await tap('Appearance');
    await tap('Dark');
    await tap('Locations');
    expect(find.text('San Francisco'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('sf')),
        matching: find.text('64°'),
      ),
      findsOneWidget,
    );
    await tap('Today');
    expect(
      find.descendant(
        of: find.byType(WeatherDetails),
        matching: find.text('64°'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(HourlyForecast),
        matching: find.text('64°'),
      ),
      findsWidgets,
    );
    expect(find.text('Feels like 63°'), findsOneWidget);
    expect(find.text('H: 70°'), findsOneWidget);
    expect(find.text('L: 57°'), findsOneWidget);
    expect(find.text('11.2 mph'), findsOneWidget);
    expect(find.text('0.10 in'), findsOneWidget);
    await tap('Settings');
    await tap('°C');
    await tester.ensureVisible(find.byTooltip('Back to Today'));
    await tester.tap(find.byTooltip('Back to Today'));
    await tester.pumpAndSettle();
    expect(find.text('Feels like 17°'), findsOneWidget);
  });

  testWidgets('Les trois interrupteurs gardent leur état entre les onglets', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    const labels = [
      'Severe weather alerts',
      'Rain notifications',
      'Use current location',
    ];
    for (final label in labels) {
      final control = find.byKey(ValueKey(label));
      await tester.ensureVisible(control);
      await tester.tap(control);
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    expect(find.text('CURRENT LOCATION · DEMO'), findsOneWidget);
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    for (final label in labels) {
      expect(tester.widget<Switch>(find.byKey(ValueKey(label))).value, isTrue);
    }
  });
  for (final size in [
    const Size(320, 568),
    const Size(390, 844),
    const Size(1440, 900),
  ]) {
    testWidgets('Onglets sur $size', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const MyApp());
      for (final label in ['Settings', 'Locations', 'Today']) {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      expect(find.text('Hourly forecast'), findsOneWidget);
    });
  }
}
