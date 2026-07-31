import 'package:flutter/material.dart';

class SharedAppThemes {
  /// Patient App Theme (Green Palette)
  static ThemeData get patientTheme => ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xFFF7FFEE),
        primaryColor: const Color(0xFF16833D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16833D),
          primary: const Color(0xFF16833D),
          secondary: const Color(0xFFC2E96A),
        ),
      );

  /// Doctor App Theme (Blue Palette)
  static ThemeData get doctorTheme => ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF8FCFF),
        primaryColor: const Color(0xff005AC4),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff005AC4),
          primary: const Color(0xff005AC4),
          secondary: const Color(0xffA1D8FF),
        ),
      );

  /// Hospital App Theme (Navy Palette)
  static ThemeData get hospitalTheme => ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF0F9FF),
        primaryColor: const Color(0xff0A2540),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0A2540),
          primary: const Color(0xff0A2540),
          secondary: const Color(0xff0EA5E9),
        ),
      );

  /// Laboratory App Theme (Purple Palette)
  static ThemeData get labTheme => ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF5F3FF),
        primaryColor: const Color(0xff5B21B6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff5B21B6),
          primary: const Color(0xff5B21B6),
          secondary: const Color(0xff7C3AED),
        ),
      );

  /// Pharmacy App Theme (Teal Palette)
  static ThemeData get pharmacyTheme => ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF0FDF4),
        primaryColor: const Color(0xff0F766E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0F766E),
          primary: const Color(0xff0F766E),
          secondary: const Color(0xff059669),
        ),
      );

  /// Emergency Ambulance App Theme (Red Palette)
  static ThemeData get ambulanceTheme => ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffFEF2F2),
        primaryColor: const Color(0xffDC2626),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xffDC2626),
          primary: const Color(0xffDC2626),
          secondary: const Color(0xff991B1B),
        ),
      );

  /// Admin Panel Theme (Executive Dark Palette)
  static ThemeData get adminTheme => ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF8FAFC),
        primaryColor: const Color(0xff111827),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff111827),
          primary: const Color(0xff111827),
          secondary: const Color(0xff2563EB),
        ),
      );
}
