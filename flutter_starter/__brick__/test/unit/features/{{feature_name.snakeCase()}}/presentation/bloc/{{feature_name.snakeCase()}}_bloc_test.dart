import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:{{project_name.snakeCase()}}/features/{{feature_name.snakeCase()}}/presentation/bloc/{{feature_name.snakeCase()}}_bloc.dart';

void main() {
  group('{{feature_name.pascalCase()}}Bloc', () {
    late {{feature_name.pascalCase()}}Bloc {{feature_name.camelCase()}}Bloc;

    setUp(() {
      {{feature_name.camelCase()}}Bloc = {{feature_name.pascalCase()}}Bloc();
    });

    tearDown(() {
      {{feature_name.camelCase()}}Bloc.close();
    });

    test('initial state should be {{feature_name.pascalCase()}}Initial', () {
      // Assert
      expect({{feature_name.camelCase()}}Bloc.state, equals(const {{feature_name.pascalCase()}}State.initial()));
    });

    group('Load{{feature_name.pascalCase()}}Event', () {
      blocTest<{{feature_name.pascalCase()}}Bloc, {{feature_name.pascalCase()}}State>(
        'emits [loading, loaded] when Load{{feature_name.pascalCase()}}Event is added',
        build: () => {{feature_name.camelCase()}}Bloc,
        act: (bloc) => bloc.add(const {{feature_name.pascalCase()}}Event.load()),
        expect: () => [
          const {{feature_name.pascalCase()}}State.loading(),
          const {{feature_name.pascalCase()}}State.loaded('Welcome to {{project_name.pascalCase()}}!'),
        ],
      );
    });
  });
} 