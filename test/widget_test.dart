// This is a basic Flutter widget test for the Portfolio app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:first_portfolio/main.dart';

void main() {
  testWidgets('Portfolio app loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PortfolioApp());

    // Verify that the app title is present
    expect(find.text('Portfolio'), findsWidgets);

    // Verify that hero section text is present
    expect(find.text('Hi! I\'m'), findsOneWidget);
    expect(find.text('Flutter Developer'), findsOneWidget);

    // Verify that the main buttons are present
    expect(find.text('Hire Me'), findsOneWidget);
    expect(find.text('Get Resume'), findsOneWidget);
  });

  testWidgets('Navigation buttons are present', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PortfolioApp());

    // On desktop, navigation buttons should be visible
    // Note: This test might need to be adjusted based on screen size
    
    // Verify that sections exist by checking for their titles
    expect(find.text('About Me'), findsOneWidget);
    expect(find.text('Experience & Skills'), findsOneWidget);
    expect(find.text('Awesome Portfolio'), findsOneWidget);
    expect(find.text('Education'), findsOneWidget);
  });

  testWidgets('Skills section displays correctly', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PortfolioApp());

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Verify that skill names are present
    expect(find.text('Flutter'), findsOneWidget);
    expect(find.text('Dart'), findsOneWidget);
    expect(find.text('Firebase'), findsOneWidget);
  });

  testWidgets('Social media cards are present', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PortfolioApp());

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Verify that social media links are present
    expect(find.text('LinkedIn'), findsOneWidget);
    expect(find.text('Github'), findsOneWidget);
    expect(find.text('WhatsApp'), findsOneWidget);
  });

  testWidgets('Footer displays correctly', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PortfolioApp());

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Verify footer text
    expect(find.text('© 2024 All Rights Reserved.'), findsOneWidget);
    expect(find.text('Built with Flutter ❤️'), findsOneWidget);
  });

  testWidgets('Hire Me button scrolls to contact section', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PortfolioApp());

    // Wait for initial animations
    await tester.pumpAndSettle();

    // Find and tap the "Hire Me" button
    await tester.tap(find.text('Hire Me'));
    await tester.pumpAndSettle();

    // After tapping, the contact section should be visible
    // This is a basic check - in a real scenario, you'd verify scroll position
    expect(find.text('Let\'s Be Follow'), findsOneWidget);
  });

  testWidgets('Mobile drawer opens when menu is tapped', (WidgetTester tester) async {
    // Set a mobile screen size
    tester.binding.window.physicalSizeTestValue = const Size(400, 800);
    tester.binding.window.devicePixelRatioTestValue = 1.0;

    // Build our app
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    // Find the menu icon button
    final menuButton = find.byIcon(Icons.menu);
    expect(menuButton, findsOneWidget);

    // Tap the menu button to open drawer
    await tester.tap(menuButton);
    await tester.pumpAndSettle();

    // Verify drawer items are present
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Skills'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('Contact'), findsOneWidget);
    expect(find.text('Download Resume'), findsOneWidget);

    // Reset the screen size
    addTearDown(tester.binding.window.clearPhysicalSizeTestValue);
  });

  testWidgets('Projects are displayed with correct information', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    // Verify project titles are present
    expect(find.text('E-Commerce App'), findsOneWidget);
    expect(find.text('Social Media App'), findsOneWidget);
    expect(find.text('Fitness Tracker'), findsOneWidget);
    expect(find.text('Weather App'), findsOneWidget);
  });

  testWidgets('Education section displays correctly', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    // Verify education information
    expect(find.text('Bachelor of Technology in Computer Science'), findsOneWidget);
    expect(find.text('Flutter Development Certification'), findsOneWidget);
  });
}