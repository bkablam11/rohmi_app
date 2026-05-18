import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color rohmiBlue = Color(0xFF00A8FF);
  static const Color rohmiOrange = Color(0xFFFF7600);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: rohmiBlue,
        primary: rohmiBlue,
        secondary: rohmiOrange,
      ),
      textTheme: GoogleFonts.quicksandTextTheme(),

      // Correction ici pour le CardTheme
      // Dans ton ThemeData (app_theme.dart)
      cardTheme: const CardThemeData(
        // Utilise CardThemeData et non CardTheme
        elevation: 4,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25)),
        ),
      ),

      // Bouton "Jumbo" comme dans ton prototype
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: rohmiOrange,
          foregroundColor: Colors.white,
          minimumSize: const Size(200, 60), // Plus large pour l'accessibilité
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
