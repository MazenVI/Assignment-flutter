import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_navigation_app/app.dart';

void main() {
  /// Finds a bottom navigation label, ignoring identical text elsewhere.
  Finder navItem(String label) {
    return find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text(label),
    );
  }

  /// Scrolls the button into view before tapping it, so the test also works
  /// on short screens where the button starts below the fold.
  Future<void> tapButton(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('Home page shows its name, image and icon', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NavigationDemoApp());

    expect(find.text('Home Page'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byIcon(Icons.home_rounded), findsWidgets);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
  });

  testWidgets('Home → About button opens the About page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NavigationDemoApp());

    await tapButton(tester, find.widgetWithText(FilledButton, 'Go to About'));

    expect(find.text('About Page'), findsOneWidget);
    expect(find.text('Home Page'), findsNothing);
  });

  testWidgets('About → Contact button opens the Contact page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NavigationDemoApp());

    await tapButton(tester, find.widgetWithText(FilledButton, 'Go to About'));
    await tapButton(tester, find.widgetWithText(FilledButton, 'Go to Contact'));

    expect(find.text('Contact Page'), findsOneWidget);
  });

  testWidgets('Bottom navigation bar switches between pages', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NavigationDemoApp());

    await tester.tap(navItem('Contact'));
    await tester.pumpAndSettle();
    expect(find.text('Contact Page'), findsOneWidget);

    await tester.tap(navItem('About'));
    await tester.pumpAndSettle();
    expect(find.text('About Page'), findsOneWidget);

    await tester.tap(navItem('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Home Page'), findsOneWidget);
  });

  testWidgets('Back to Home button returns to the Home page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NavigationDemoApp());

    await tester.tap(navItem('Contact'));
    await tester.pumpAndSettle();
    await tapButton(
      tester,
      find.widgetWithText(OutlinedButton, 'Back to Home'),
    );

    expect(find.text('Home Page'), findsOneWidget);
  });
}
