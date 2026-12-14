import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:getit/features/home/screens/home_screen.dart';
import 'package:getit/main.dart';

void main() {
  testWidgets('app shows the welcome screen and opens home', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 712);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome to GetIt.'), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);

    await tester.pump(const Duration(milliseconds: 3200));
    await tester.pump(const Duration(milliseconds: 1200));

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Recommended'), findsOneWidget);

    // Complete the splash animation's delayed reverse callback.
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('view all search ignores letter case', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 712);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 3200));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(seconds: 2));

    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'URBAN PULSE');
    await tester.pumpAndSettle();

    expect(find.text('Urban Pulse'), findsOneWidget);
    expect(find.text('Velocity Stride'), findsNothing);
  });
}
