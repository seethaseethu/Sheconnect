import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SheConnectColors {
  static const Color lavender = Color(0xFFE8E0FF);
  static const Color rose = Color(0xFFF6E6EA);
  static const Color softGreen = Color(0xFFE6F6F0);
  static const Color warmGray = Color(0xFFF8F6F9);
  static const Color primary = Color(0xFF6C5CE7); // deep lavender
  static const Color accent = Color(0xFFFF7A9B); // rose accent
  static const Color muted = Color(0xFF9E9E9E);
  static const Color text = Color(0xFF1F1F1F);
}

final ThemeData sheConnectTheme = ThemeData(
  primaryColor: SheConnectColors.primary,
  scaffoldBackgroundColor: SheConnectColors.warmGray,
  textTheme: GoogleFonts.interTextTheme().copyWith(
    headline5: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: SheConnectColors.text),
    bodyText1: GoogleFonts.inter(fontSize: 16, color: SheConnectColors.text),
    bodyText2: GoogleFonts.inter(fontSize: 14, color: SheConnectColors.muted),
  ),
  buttonTheme: ButtonThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.0)),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      textStyle: TextStyle(fontWeight: FontWeight.w600),
      primary: SheConnectColors.primary,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: BorderSide(color: Colors.transparent),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: BorderSide(color: SheConnectColors.primary),
    ),
  ),
);
