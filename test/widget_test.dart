import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:travelagent/main.dart';

Future<void> tapSearch(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Search'));
  await tester.tap(find.text('Search'));
  await tester.pump();
}

void main() {
  testWidgets('Search with an empty field asks for a destination', (tester) async {
    await tester.pumpWidget(const TravelGuideApp());
    await tapSearch(tester);
    expect(find.text('Please enter a destination first!'), findsOneWidget);
  });

  testWidgets('Search confirms the entered destination', (tester) async {
    await tester.pumpWidget(const TravelGuideApp());
    await tester.enterText(find.byType(TextField), 'Lahore');
    await tapSearch(tester);
    expect(find.text('Great choice! Planning trip to Lahore...'), findsOneWidget);
  });

  testWidgets('Bottom navigation opens the destinations list', (tester) async {
    await tester.pumpWidget(const TravelGuideApp());
    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();
    expect(find.text('Paris, France'), findsOneWidget);
  });
}
