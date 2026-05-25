import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_api_consumo/main.dart';

void main() {
  testWidgets('App displays user list page title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title of our screen is shown.
    expect(find.text('Lista de Usuários'), findsOneWidget);
  });
}
