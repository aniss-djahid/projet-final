import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_app/main.dart';

void main() {
  testWidgets('Verification de la page accueil', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('AER'), findsOneWidget);
    expect(find.text('San Francisco'), findsOneWidget);
    expect(find.text('18°'), findsOneWidget);
    expect(find.text('Partly cloudy'), findsOneWidget);
  });
}