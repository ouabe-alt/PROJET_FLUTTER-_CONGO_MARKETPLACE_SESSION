import 'package:flutter/material.dart';
import 'core/app_state.dart';
import 'screens/login_screen.dart';
import 'screens/main_navigation.dart';
import 'theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    return MaterialApp(
      title: 'Marché Congo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: LoginScreen(
        appState: appState,
        onLoginSuccess: (BuildContext context, AppState newAppState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => MainNavigation(appState: newAppState),
            ),
          );
        },
      ),
    );
  }
}
