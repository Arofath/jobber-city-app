import 'package:flutter/material.dart';

class AppThemeConfig {
  // Centralized color configuration for easy editing
  static const Color _primaryBlue = Color(0xFF2196F3);
  static const Color _primaryBlueAccent = Color(0xFF40C4FF);

  // Light Theme Colors
  static const Color _lightBackground = Colors.white;
  static const Color _lightSurface = Colors.white;
  static const Color _lightAppBar = Colors.white;
  static const Color _lightOnSurface = Colors.black;
  static const Color _lightOnBackground = Colors.black;
  static const Color _lightDivider = Color(0xFFE0E0E0);
  static const Color _lightCard = Colors.white;
  static const Color _lightInputFill = Color(0xFFF5F5F5);
  static const Color _lightHint = Colors.grey;
  static const Color _lightSwitchTrackOff = Color(0xFFE0E0E0);
  static const Color _lightSwitchThumbOff = Color(0xFFBDBDBD);

  // Dark Theme Colors
  static const Color _darkBackground = Color(0xFF181A1F);
  static const Color _darkSurface = Color(0xFF1E1E1E);
  static const Color _darkAppBar = Color(0xFF1E1E1E);
  static const Color _darkOnSurface = Colors.white;
  static const Color _darkOnBackground = Colors.white;
  static const Color _darkDivider = Color(0xFF333333);
  static const Color _darkCard = Color(0xFF1F222A);
  static const Color _darkInputFill = Color(0xFF1A1D29);
  static const Color _darkHint = Colors.grey;
  static const Color _darkSwitchTrackOff = Color(0xFF424242);
  static const Color _darkSwitchThumbOff = Color(0xFF757575);

  // Custom Colors (used in extensions)
  static const Color _darkBackgroundCard = Color(0xFF1F222A);
  static const Color _darkSearchBackground = Color(0xFF1F222A);
  static const Color _darkMessageBubble = Color(0xFF35383F);
  static const Color _darkLogoutButton = Color(0xFF35383F);
  static const Color _darkInviteFriendsBackground = Color(0xFF121212);

  static const Color _lightSearchBackground = Color(0xFFF5F5F5);
  static const Color _lightMessageBubble = Color(0xFFF5F5F5);
  static const Color _lightLogoutButton = Color(0xFFE3F2FD);
  static const Color _lightInviteFriendsBackground = Color(0xFFFAFAFA);
  static const Color _lightTextSecondary = Color(0xFF757575);

  // Typography
  static const TextStyle _appBarTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle _dialogTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle _hintText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w200,
  );

  // Border Radius
  static final BorderRadius _inputBorderRadius = BorderRadius.circular(18);

  // Spacing
  static final EdgeInsets _inputPadding = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 17,
  );

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: _lightBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: _lightAppBar,
        foregroundColor: _lightOnSurface,
        elevation: 0,
        titleTextStyle: _appBarTitle.copyWith(color: _lightOnSurface),
      ),
      dividerTheme: const DividerThemeData(
        color: _lightDivider,
        thickness: 1.2,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(fontSize: 16, color: _lightOnBackground),
        bodyMedium: TextStyle(fontSize: 16, color: _lightOnBackground),
        titleLarge: TextStyle(fontSize: 16, color: _lightOnBackground),
        titleMedium: TextStyle(fontSize: 16, color: _lightOnBackground),
      ),
      iconTheme: IconThemeData(color: _lightOnSurface),
      listTileTheme: const ListTileThemeData(
        titleTextStyle: TextStyle(color: _lightOnSurface),
        subtitleTextStyle: TextStyle(color: _lightOnSurface),
        iconColor: _lightOnSurface,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: _lightSurface,
        titleTextStyle: _dialogTitle.copyWith(color: _lightOnSurface),
        contentTextStyle: TextStyle(color: _lightOnSurface),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: _lightSurface,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return _lightSwitchThumbOff;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _primaryBlue;
          }
          return _lightSwitchTrackOff;
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightInputFill,
        hintStyle: _hintText.copyWith(color: _lightHint),
        border: OutlineInputBorder(
          borderRadius: _inputBorderRadius,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: _inputBorderRadius,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: _inputBorderRadius,
          borderSide: BorderSide.none,
        ),
        contentPadding: _inputPadding,
      ),
      cardTheme: CardThemeData(color: _lightCard, elevation: 0),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _darkBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: _darkAppBar,
        foregroundColor: _darkOnSurface,
        elevation: 0,
        titleTextStyle: _appBarTitle.copyWith(color: _darkOnSurface),
      ),
      dividerTheme: const DividerThemeData(color: _darkDivider, thickness: 1.2),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(fontSize: 16, color: _darkOnBackground),
        bodyMedium: TextStyle(fontSize: 16, color: _darkOnBackground),
        titleLarge: TextStyle(fontSize: 16, color: _darkOnBackground),
        titleMedium: TextStyle(fontSize: 16, color: _darkOnBackground),
      ),
      iconTheme: IconThemeData(color: _darkOnSurface),
      listTileTheme: const ListTileThemeData(
        titleTextStyle: TextStyle(color: _darkOnSurface),
        subtitleTextStyle: TextStyle(color: Colors.white70),
        iconColor: _darkOnSurface,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: _darkSurface,
        titleTextStyle: _dialogTitle.copyWith(color: _darkOnSurface),
        contentTextStyle: TextStyle(color: _darkOnSurface),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: _darkSurface,
      ),
      cardTheme: CardThemeData(color: _darkCard),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return _darkSwitchThumbOff;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _primaryBlue;
          }
          return _darkSwitchTrackOff;
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkInputFill,
        hintStyle: _hintText.copyWith(color: _darkHint),
        border: OutlineInputBorder(
          borderRadius: _inputBorderRadius,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: _inputBorderRadius,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: _inputBorderRadius,
          borderSide: BorderSide.none,
        ),
        contentPadding: _inputPadding,
      ),
    );
  }
}

// Extension for custom colors used throughout the app
extension AppThemeExtension on ThemeData {
  Color get backgroundCardColor {
    return brightness == Brightness.dark
        ? AppThemeConfig._darkBackgroundCard
        : AppThemeConfig._lightCard;
  }

  Color get searchBackgroundColor {
    return brightness == Brightness.dark
        ? AppThemeConfig._darkSearchBackground
        : AppThemeConfig._lightSearchBackground;
  }

  Color get textColor {
    return brightness == Brightness.dark
        ? AppThemeConfig._darkOnSurface
        : AppThemeConfig._lightTextSecondary;
  }

  Color get shadowColor {
    return brightness == Brightness.dark
        ? Colors.transparent
        : Colors.grey.shade200;
  }

  Color get inviteFriendsBackground => brightness == Brightness.dark
      ? AppThemeConfig._darkInviteFriendsBackground
      : AppThemeConfig._lightInviteFriendsBackground;

  Color get messageBubbleColor => brightness == Brightness.dark
      ? AppThemeConfig._darkMessageBubble
      : AppThemeConfig._lightMessageBubble;

  Color get logoutButtonColor => brightness == Brightness.dark
      ? AppThemeConfig._darkLogoutButton
      : AppThemeConfig._lightLogoutButton;

  Color get textButtonColor => brightness == Brightness.dark
      ? AppThemeConfig._darkOnSurface
      : AppThemeConfig._primaryBlueAccent;
}
