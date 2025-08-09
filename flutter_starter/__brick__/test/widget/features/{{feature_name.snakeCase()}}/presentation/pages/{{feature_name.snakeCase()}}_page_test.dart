import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{project_name.snakeCase()}}/features/{{feature_name.snakeCase()}}/presentation/bloc/{{feature_name.snakeCase()}}_bloc.dart';
import 'package:{{project_name.snakeCase()}}/features/{{feature_name.snakeCase()}}/presentation/pages/{{feature_name.snakeCase()}}_page.dart';

class Mock{{feature_name.pascalCase()}}Bloc extends MockCubit<{{feature_name.pascalCase()}}State> implements {{feature_name.pascalCase()}}Bloc {}

void main() {
  group('{{feature_name.pascalCase()}}Page', () {
    late Mock{{feature_name.pascalCase()}}Bloc mock{{feature_name.pascalCase()}}Bloc;

    setUp(() {
      mock{{feature_name.pascalCase()}}Bloc = Mock{{feature_name.pascalCase()}}Bloc();
    });

    Widget createWidgetUnderTest() {
      return MaterialApp(
        home: BlocProvider<{{feature_name.pascalCase()}}Bloc>(
          create: (context) => mock{{feature_name.pascalCase()}}Bloc,
          child: const {{feature_name.pascalCase()}}Page(),
        ),
      );
    }

    testWidgets('should display initial state correctly', (WidgetTester tester) async {
      // Arrange
      when(() => mock{{feature_name.pascalCase()}}Bloc.state).thenReturn(const {{feature_name.pascalCase()}}State.initial());

      // Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.text('{{project_name.pascalCase()}}'), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('should display loading indicator when loading', (WidgetTester tester) async {
      // Arrange
      when(() => mock{{feature_name.pascalCase()}}Bloc.state).thenReturn(const {{feature_name.pascalCase()}}State.loading());

      // Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display data when loaded', (WidgetTester tester) async {
      // Arrange
      const testData = 'Test Data';
      when(() => mock{{feature_name.pascalCase()}}Bloc.state).thenReturn(const {{feature_name.pascalCase()}}State.loaded(testData));

      // Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.text(testData), findsOneWidget);
    });

    testWidgets('should display error message when error occurs', (WidgetTester tester) async {
      // Arrange
      const errorMessage = 'Test Error';
      when(() => mock{{feature_name.pascalCase()}}Bloc.state).thenReturn(const {{feature_name.pascalCase()}}State.error(errorMessage));

      // Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.text('Error: $errorMessage'), findsOneWidget);
    });

    testWidgets('should trigger load event when FloatingActionButton is pressed', (WidgetTester tester) async {
      // Arrange
      when(() => mock{{feature_name.pascalCase()}}Bloc.state).thenReturn(const {{feature_name.pascalCase()}}State.initial());

      // Act
      await tester.pumpWidget(createWidgetUnderTest());
      await tester.tap(find.byType(FloatingActionButton));

      // Assert
      verify(() => mock{{feature_name.pascalCase()}}Bloc.add(const {{feature_name.pascalCase()}}Event.load())).called(1);
    });
  });
} 