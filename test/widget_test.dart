import 'package:flutter_test/flutter_test.dart';
import 'package:assignment3/main.dart';

void main() {
  testWidgets('Smart Home Dashboard smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartHomeApp());
    expect(find.text('Smart Home Dashboard'), findsOneWidget);
  });
}