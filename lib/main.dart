import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const GymFitnessApp());
}

class GymFitnessApp extends StatelessWidget {
  const GymFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF20D6C2);
    return MaterialApp(
      title: 'FitStart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090D10),
        colorScheme: const ColorScheme.dark(
          primary: teal,
          secondary: teal,
          surface: Color(0xFF151D22),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF090D10),
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF151D22),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: teal),
          ),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}
