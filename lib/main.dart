// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simulacro Sorgo',
      theme: ThemeData(
        useMaterial3: true,
        // Use a red seed so the whole colorScheme shifts to reds
        colorSchemeSeed: Colors.red,
        brightness: Brightness.light,
        // AppBar: slightly stronger red and centered title for a cleaner look
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.red.shade700,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
        ),
        // Elevated buttons: rounded, slightly taller and prominent
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade600,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
        ),
        // Cards: leave default card theme (screens use colorScheme for accents)
        // Inputs: subtle red-tinged fill and rounded borders
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.red.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: Colors.red.shade700,
          contentTextStyle: const TextStyle(color: Colors.white),
        ),
        // Slightly brighter scaffold background for contrast with red accents
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const LoginScreen(),
    );
  }
}
