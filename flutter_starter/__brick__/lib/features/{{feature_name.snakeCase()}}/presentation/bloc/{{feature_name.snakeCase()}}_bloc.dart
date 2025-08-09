import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part '{{feature_name.snakeCase()}}_bloc.freezed.dart';
part '{{feature_name.snakeCase()}}_event.dart';
part '{{feature_name.snakeCase()}}_state.dart';

@injectable
class {{feature_name.pascalCase()}}Bloc extends Bloc<{{feature_name.pascalCase()}}Event, {{feature_name.pascalCase()}}State> {
  {{feature_name.pascalCase()}}Bloc() : super(const {{feature_name.pascalCase()}}State.initial()) {
    on<{{feature_name.pascalCase()}}Event>((event, emit) async {
      await event.when(
        started: () => _onStarted(emit),
        loadData: () => _onLoadData(emit),
      );
    });
  }

  Future<void> _onStarted(Emitter<{{feature_name.pascalCase()}}State> emit) async {
    emit(const {{feature_name.pascalCase()}}State.loading());
    // Add your logic here
    await Future.delayed(const Duration(seconds: 1));
    emit(const {{feature_name.pascalCase()}}State.loaded('Welcome to {{project_name.titleCase()}}!'));
  }

  Future<void> _onLoadData(Emitter<{{feature_name.pascalCase()}}State> emit) async {
    emit(const {{feature_name.pascalCase()}}State.loading());
    try {
      // Add your data loading logic here
      await Future.delayed(const Duration(seconds: 1));
      emit(const {{feature_name.pascalCase()}}State.loaded('Data loaded successfully!'));
    } catch (e) {
      emit({{feature_name.pascalCase()}}State.error(e.toString()));
    }
  }
} 