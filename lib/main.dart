import 'package:flutter/material.dart';
import 'src/core/theme/app_theme.dart';
import 'src/core/theme/theme_controller.dart';
import 'src/presentation/auth/login/login_page.dart';
import 'src/presentation/auth/register/register_page.dart';
import 'src/presentation/pages/home_page.dart';
import 'src/presentation/pages/config_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeController _themeController = ThemeController(initial: ThemeMode.light);

  @override
  void dispose() {
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeControllerProvider(
      controller: _themeController,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: _themeController.notifier,
        builder: (context, mode, _) {
          return MaterialApp(
            title: 'Flutter Theme App',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: mode,
            // Start the app in the Login screen so users see auth first
            initialRoute: 'login',
            routes: {
              '/': (context) => const HomePage(),
              'login': (context) => const LoginPage(),
              'register': (context) => const RegisterPage(),
              'config': (context) => const ConfigPage(),
            },
          );
        },
      ),
    );
  }
}

