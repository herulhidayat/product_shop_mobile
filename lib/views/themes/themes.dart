import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData _getTheme(ThemeData base) {
  return base.copyWith(
    inputDecorationTheme: InputDecorationTheme(
      // contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      hintStyle: base.textTheme.bodyMedium?.copyWith(
        color: base.colorScheme.secondary,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      helperStyle: base.textTheme.bodyMedium?.copyWith(
        color: base.colorScheme.primary,
      ),
      labelStyle: base.textTheme.bodyMedium?.copyWith(),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: base.colorScheme.outlineVariant),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: base.colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: base.colorScheme.outlineVariant),
      ),
      fillColor: Colors.transparent,
      filled: true,
    ),
  );
}

class ThemesConfig {
  ThemeData get lightTheme {
    return _getTheme(
      ThemeData(
        textTheme: GoogleFonts.interTextTheme(),
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
    );
  }

  ThemeData get darkTheme {
    return _getTheme(
      ThemeData(
        textTheme: GoogleFonts.interTextTheme(),
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: Colors.black,
      ),
    );
  }
}
