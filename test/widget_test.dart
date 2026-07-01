import 'package:flutter_test/flutter_test.dart';
import 'package:activite5/main.dart';

void main() {
  testWidgets('Application se lance sans erreur', (tester) async {
    await tester.pumpWidget(const MonApplication());
    expect(find.text('Gestion des rédacteurs'), findsOneWidget);
  });
}
