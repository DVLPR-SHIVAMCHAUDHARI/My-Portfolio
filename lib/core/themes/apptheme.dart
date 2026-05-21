import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const backgroundColor = Color(0xFF0B0F19);
  static const cardColor = Color(0xFF111827);
  static const primaryColor = Color(0xFF00D1FF);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: backgroundColor,

    colorScheme: const ColorScheme.dark(primary: primaryColor),

    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),

    useMaterial3: true,
  );
}
