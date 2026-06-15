// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:sky_pulse_weather/main.dart';

void main() {
  testWidgets('Weather app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SkyPulseWeather());

    // Verify that our app starts and shows something (e.g., the title or a temperature).
    // Note: Since this is a smoke test and the actual content depends on HomePage,
    // we just check if the app builds without crashing.
    expect(find.byType(SkyPulseWeather), findsOneWidget);
  });
}
