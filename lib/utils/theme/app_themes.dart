import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/fonts/app_text_style.dart';

class AppThemes {
  // ពណ៌ទូទៅដែលមិនប្រែប្រួល
  static const Color primaryColor = Color(0xFF246AFD);
  static const Color errorColor = Color(0xFFF97677);

  // 🌟 ១. ការកំណត់សម្រាប់ Light Mode
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      surface: Colors.white,
      onSurface: Color(0xFF212121), // ពណ៌អក្សរ (textPrimary)
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Color(0xFF212121), // ពណ៌អក្សរលើ AppBar
      elevation: 0,
    ),
    dividerColor: const Color(0xFFEBEDF5),
    textTheme: TextTheme(
      displayLarge: AppTextStyles.display.copyWith(color: Colors.black),
      bodyLarge: AppTextStyles.body.copyWith(color: Colors.black),
      bodyMedium: AppTextStyles.body.copyWith(
        fontSize: 14,
        color: Colors.black87,
      ),
    ),
  );

  // 🌟 ២. ការកំណត់សម្រាប់ Dark Mode (យកពណ៌របស់អ្នកមកប្រើទីនេះ)
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212), // dark color របស់អ្នក
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      surface: Color(0xFF16181E), // ផ្ទៃ Card ពេល Dark Mode
      onSurface: Colors.white, // ពណ៌អក្សរពេល Dark Mode
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF121212),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    dividerColor: const Color(0xFF252836),
    textTheme: TextTheme(
      displayLarge: AppTextStyles.display.copyWith(color: Colors.white),
      bodyLarge: AppTextStyles.body.copyWith(color: Colors.white),
      bodyMedium: AppTextStyles.body.copyWith(
        fontSize: 14,
        color: Colors.white70,
      ),
    ),
  );
}
