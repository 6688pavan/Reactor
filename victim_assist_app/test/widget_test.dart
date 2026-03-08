import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:victim_assist_app/views/victim_details_view.dart';

void main() {
  testWidgets('VictimDetailsView has a title and a back button', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: VictimDetailsView()));

    // Verify if the title is present
    expect(find.text('Victim Details'), findsOneWidget);

    // Verify if the back button is present
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
  });

  testWidgets('VictimDetailsView displays victim information', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: VictimDetailsView()));

    // Verify if the victim name is displayed
    expect(find.text('Sarah Johnson'), findsOneWidget);

    // Verify if the need type is displayed
    expect(find.text('Medical'), findsOneWidget);

    // Verify if the urgency is displayed
    expect(find.text('High Priority'), findsOneWidget);

    // Verify if the address is displayed
    expect(find.text('123 Flood Zone St, District 5'), findsOneWidget);
  });

  testWidgets('VictimDetailsView has action buttons', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: VictimDetailsView()));

    // Verify if the Call button is present
    expect(find.text('Call'), findsOneWidget);

    // Verify if the Message button is present
    expect(find.text('Message'), findsOneWidget);

    // Verify if the Report Issue button is present
    expect(find.text('Report Issue'), findsOneWidget);
  });

  testWidgets('VictimDetailsView shows navigation button when not completed', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: VictimDetailsView()));

    // Verify if the Mark as En Route button is present
    expect(find.text('Mark as En Route'), findsOneWidget);
  });

  testWidgets('VictimDetailsView shows mission completed message when completed', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: VictimDetailsView()));

    // Simulate marking the mission as completed
    await tester.tap(find.text('Mark as En Route'));
    await tester.pump();
    await tester.tap(find.text('Mark as Helping'));
    await tester.pump();
    await tester.tap(find.text('Mark as Completed'));
    await tester.pump();

    // Verify if the mission completed message is displayed
    expect(find.text('Mission Completed!'), findsOneWidget);
    expect(find.text('Great job helping Sarah Johnson'), findsOneWidget);
  });
}