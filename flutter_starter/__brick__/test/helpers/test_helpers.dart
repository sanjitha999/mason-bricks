import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:{{project_name.snakeCase()}}/core/di/injection.dart';

/// Test helpers and utilities for {{project_name.pascalCase()}} tests
class TestHelpers {
  /// Creates a MaterialApp wrapper for widget testing
  static Widget createMaterialApp({
    required Widget child,
    List<BlocProvider>? providers,
  }) {
    return MaterialApp(
      home: providers != null
          ? MultiBlocProvider(
              providers: providers,
              child: child,
            )
          : child,
    );
  }

  /// Sets up dependency injection for tests
  static void setupDependencyInjection() {
    if (GetIt.instance.isRegistered<Object>()) {
      GetIt.instance.reset();
    }
    configureDependencies();
  }

  /// Tears down dependency injection after tests
  static void tearDownDependencyInjection() {
    GetIt.instance.reset();
  }
}

/// Custom matchers for testing
class TestMatchers {
  /// Matches if the widget is in loading state
  static Matcher isLoading() => _IsInLoadingState();

  /// Matches if the widget displays error
  static Matcher hasError(String errorMessage) => _HasErrorMessage(errorMessage);
}

class _IsInLoadingState extends Matcher {
  @override
  Description describe(Description description) {
    return description.add('widget is in loading state');
  }

  @override
  bool matches(Object? item, Map<dynamic, dynamic> matchState) {
    // Implement custom loading state detection logic
    return true; // Placeholder
  }
}

class _HasErrorMessage extends Matcher {
  final String expectedError;

  _HasErrorMessage(this.expectedError);

  @override
  Description describe(Description description) {
    return description.add('widget displays error: $expectedError');
  }

  @override
  bool matches(Object? item, Map<dynamic, dynamic> matchState) {
    // Implement custom error message detection logic
    return true; // Placeholder
  }
} 