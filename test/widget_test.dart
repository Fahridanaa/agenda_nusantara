import 'package:flutter_test/flutter_test.dart';
import 'package:agenda_nusantara/main.dart';

void main() {
  testWidgets('App should render login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const AgendaNusantaraApp());
    expect(find.text('LOGIN'), findsOneWidget);
  });
}
