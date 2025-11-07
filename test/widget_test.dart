// This is a basic Flutter widget test for the Sports Tracker MQTT Dashboard.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/main.dart';

void main() {
  testWidgets('Sports Tracker app loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is present
    expect(find.text('Sports Tracker MQTT'), findsOneWidget);

    // Verify that connection status text is present
    expect(find.textContaining('MQTT Broker Status:'), findsOneWidget);

    // Verify that bottom navigation bar is present with expected tabs
    expect(find.text('Connection'), findsOneWidget);
    expect(find.text('Parameters'), findsOneWidget);
    expect(find.text('Set Thresholds'), findsOneWidget);
    expect(find.text('View Thresholds'), findsOneWidget);
    expect(find.text('Graphs'), findsOneWidget);

    // Verify that the Connect to HiveMQ button is present
    expect(find.text('Connect to HiveMQ'), findsOneWidget);

    // Verify that sport mode buttons are present
    expect(find.text('Soccer'), findsOneWidget);
    expect(find.text('Running'), findsOneWidget);
    expect(find.text('Basketball'), findsOneWidget);
  });

  testWidgets('Navigation between tabs works', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Start on Connection tab (index 0)
    expect(find.text('Connect to HiveMQ'), findsOneWidget);

    // Tap on Parameters tab (index 1)
    await tester.tap(find.text('Parameters'));
    await tester.pump();

    // Verify we're on Parameters tab - should show "Selected Mode:" text
    expect(find.textContaining('Selected Mode:'), findsOneWidget);

    // Tap on Graphs tab (index 4)
    await tester.tap(find.text('Graphs'));
    await tester.pump();

    // Verify we're on Graphs tab - should show "Performance Graphs" text
    expect(find.text('Performance Graphs'), findsOneWidget);
  });
}
