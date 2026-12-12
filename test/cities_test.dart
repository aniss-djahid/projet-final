import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/models/city_book.dart';
import 'package:meteo_app/models/city_catalog.dart';

void main() {
  test('Ajout sans doublon et recherche sans accent', () {
    final book = CityBook();
    final toronto = catalog.firstWhere((c) => c.id == 'tor');
    book.add(toronto);
    book.add(toronto);
    expect(book.cities.where((c) => c.id == 'tor'), hasLength(1));
    expect(searchKey(' MONTRÉAL '), 'montreal');
  });
}
