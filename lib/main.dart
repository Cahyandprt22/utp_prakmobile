import 'package:flutter/material.dart';

// IMPORT SEMUA SCREEN
import 'screens/splash_screen.dart';
import 'screens/register_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/shorts_screen.dart';

void main() {
  runApp(const JustduitApp());
}

class JustduitApp extends StatelessWidget {
  const JustduitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Justduit',

      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        fontFamily: 'Poppins',
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.white70,
        ),
      ),

      // ➤ PERTAMA KALI: SPLASH
      initialRoute: SplashScreen.route,

      routes: {
        SplashScreen.route: (context) => const SplashScreen(),
        RegisterScreen.route: (context) => const RegisterScreen(),
        DashboardScreen.route: (context) => const DashboardScreen(),
        ShortsScreen.route: (context) => const ShortsScreen(),
      },
    );
  }
}
