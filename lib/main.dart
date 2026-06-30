import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'services/jadwal_service.dart';

void main() {
  runApp(UhnClassMateApp(jadwalService: JadwalService()));
}

class UhnClassMateApp extends StatelessWidget {
  const UhnClassMateApp({super.key, required this.jadwalService});

  final JadwalService jadwalService;

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF1565C0);
    const accentYellow = Color(0xFFFFC107);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UHN ClassMate',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          primary: primaryBlue,
          secondary: accentYellow,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: accentYellow,
          foregroundColor: Color(0xFF0D47A1),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: primaryBlue, width: 2),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      home: LoginScreen(jadwalService: jadwalService),
    );
  }
}
