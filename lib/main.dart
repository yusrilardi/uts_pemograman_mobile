// lib/main.dart
import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Warna dasar yang akan digunakan untuk seluruh aplikasi
    const Color seedColor = Colors.green;

    return MaterialApp(
      title: 'Kampus Feedback',
      themeMode: ThemeMode.system, // Otomatis mengikuti tema sistem (terang/gelap)

      // TEMA UNTUK MODE TERANG (LIGHT MODE)
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins', // Opsional, jika Anda menambahkannya di pubspec.yaml
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: seedColor,
          foregroundColor: Colors.white,
          elevation: 2.0,
          centerTitle: true,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
      ),

      // TEMA UNTUK MODE GELAP (DARK MODE)
      darkTheme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins', // Opsional, jika Anda menambahkannya di pubspec.yaml
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          elevation: 2.0,
          centerTitle: true,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
      ),

      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}