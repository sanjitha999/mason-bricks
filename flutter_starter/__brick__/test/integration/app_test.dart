import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:{{project_name.snakeCase()}}/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('{{project_name.pascalCase()}} Integration Tests', () {
    testWidgets('app should start and display home page', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Verify the app bar is displayed
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('{{project_name.pascalCase()}}'), findsOneWidget);

      // Verify the floating action button is present
      expect(find.byType(FloatingActionButton), findsOneWidget);
    });

    testWidgets('should load data when floating action button is tapped', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Tap the floating action button
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      // Verify the data is loaded and displayed
      expect(find.text('Welcome to {{project_name.pascalCase()}}!'), findsOneWidget);
    });

    testWidgets('should handle navigation flow', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Verify we're on the home page
      expect(find.text('{{project_name.pascalCase()}}'), findsOneWidget);

      // Add more navigation tests as your app grows
    });
  });
} 