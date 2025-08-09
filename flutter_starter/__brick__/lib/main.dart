import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/{{theme_name.snakeCase()}}.dart';
import 'features/{{feature_name.snakeCase()}}/presentation/bloc/{{feature_name.snakeCase()}}_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configure dependencies
  await configureDependencies();
  
  runApp(const {{project_name.pascalCase()}}App());
}

class {{project_name.pascalCase()}}App extends StatelessWidget {
  const {{project_name.pascalCase()}}App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<{{feature_name.pascalCase()}}Bloc>(),
        ),
      ],
      child: MaterialApp(
        title: '{{project_name.titleCase()}}',
        theme: {{theme_name.pascalCase()}}.lightTheme,
        darkTheme: {{theme_name.pascalCase()}}.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: '/',
        onGenerateRoute: AppRouter.onGenerateRoute,
        onUnknownRoute: AppRouter.onUnknownRoute,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
} 