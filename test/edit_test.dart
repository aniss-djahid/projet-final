import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/main.dart';
import 'package:meteo_app/models/city_book.dart';

void main() {
  test(
    'Le surnom conserve les mesures et la sélection change après le retrait',
    () {
      final book = CityBook();
      final city = book.selected;

      book.rename(city.id, 'Home');

      expect(book.selected.name, 'Home');
      expect(book.selected.hourly, city.hourly);

      book.remove(city.id);

      expect(book.contains(city.id), isFalse);
      expect(book.selected.id, isNot(city.id));
    },
  );

  testWidgets(
    'Renommer, annuler puis confirmer la suppression',
    (tester) async {
      await tester.pumpWidget(const MyApp());

      Future<void> tap(Finder target) async {
        await tester.ensureVisible(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      final edit = find.byKey(const ValueKey('edit-sf'));

      await tap(find.text('Locations'));
      await tap(edit);

      await tester.enterText(find.byType(TextFormField), '   ');
      await tap(find.text('Save'));

      expect(find.text('Enter a name'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'Maison');
      await tap(find.text('Save'));

      expect(find.text('Maison'), findsOneWidget);

      await tap(find.text('Today'));

      expect(find.text('Maison'), findsOneWidget);

      await tap(find.text('Locations'));
      await tap(edit);

      await tap(find.text('Remove'));
      await tap(find.text('Cancel').last);

      expect(find.byType(TextFormField), findsOneWidget);

      await tap(find.text('Remove'));
      await tap(find.text('Remove').last);

      expect(edit, findsNothing);
      expect(find.text('2 cities'), findsOneWidget);

      await tap(find.text('Today'));

      expect(find.text('New York'), findsOneWidget);
    },
  );
}