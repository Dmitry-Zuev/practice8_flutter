import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'di/di.dart';
import 'models/framework_info.dart';
import 'models/user_profile_data.dart';
import 'pages/detail_page.dart';
import 'pages/home/bloc/home_bloc.dart';
import 'pages/home_page.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Кроссплатформенные фреймворки',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
      ),
      initialRoute: Routes.loading,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case Routes.loading:
            return MaterialPageRoute<void>(
              builder: (_) => const LoadingPage(),
              settings: settings,
            );
          case Routes.login:
            return MaterialPageRoute<void>(
              builder: (_) => const LoginPage(),
              settings: settings,
            );
          case Routes.register:
            return MaterialPageRoute<UserProfileData>(
              builder: (_) => const RegisterPage(),
              settings: settings,
            );
          case Routes.home:
            final profile = settings.arguments;
            if (profile is UserProfileData) {
              return MaterialPageRoute<void>(
                builder: (_) => BlocProvider(
                  create: (_) =>
                      getIt<HomeBloc>()..add(const LoadFrameworksEvent()),
                  child: HomePage(profile: profile),
                ),
                settings: settings,
              );
            }
            break;
          case Routes.detail:
            final framework = settings.arguments;
            if (framework is FrameworkInfo) {
              return MaterialPageRoute<int>(
                builder: (_) => DetailPage(framework: framework),
                settings: settings,
              );
            }
            break;
        }
        return MaterialPageRoute<void>(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Маршрут не найден'))),
        );
      },
    );
  }
}
