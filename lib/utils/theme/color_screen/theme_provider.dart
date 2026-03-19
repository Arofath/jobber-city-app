import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_theme_config.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';
  static const String _systemThemeKey = 'use_system_theme';

  bool _isDarkMode = false;
  bool _useSystemTheme = true;
  SharedPreferences? _prefs;

  bool get isDarkMode => _isDarkMode;
  bool get useSystemTheme => _useSystemTheme;

  ThemeProvider() {
    _loadThemeMode();
  }

  ThemeMode get themeMode {
    if (_useSystemTheme) {
      return ThemeMode.system;
    }
    return _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  ThemeData get currentTheme {
    if (_useSystemTheme) {
      final systemBrightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;
      return systemBrightness == Brightness.dark
          ? AppThemeConfig.darkTheme
          : AppThemeConfig.lightTheme;
    }
    return _isDarkMode ? AppThemeConfig.darkTheme : AppThemeConfig.lightTheme;
  }

  Future<void> _loadThemeMode() async {
    _prefs = await SharedPreferences.getInstance();
    _isDarkMode = _prefs?.getBool(_themeKey) ?? false;
    _useSystemTheme = _prefs?.getBool(_systemThemeKey) ?? true;

    // Listen to system theme changes
    WidgetsBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        () {
          if (_useSystemTheme) {
            final systemBrightness =
                WidgetsBinding.instance.platformDispatcher.platformBrightness;
            _isDarkMode = systemBrightness == Brightness.dark;
            notifyListeners();
          }
        };

    // Ensure initial theme is correctly set when following system
    if (_useSystemTheme) {
      final systemBrightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;
      _isDarkMode = systemBrightness == Brightness.dark;
    }

    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _useSystemTheme = false;
    _isDarkMode = !_isDarkMode;
    if (_prefs != null) {
      await _prefs!.setBool(_themeKey, _isDarkMode);
      await _prefs!.setBool(_systemThemeKey, _useSystemTheme);
    }
    notifyListeners();
  }

  Future<void> setTheme(bool isDark) async {
    _useSystemTheme = false;
    _isDarkMode = isDark;
    if (_prefs != null) {
      await _prefs!.setBool(_themeKey, _isDarkMode);
      await _prefs!.setBool(_systemThemeKey, _useSystemTheme);
    }
    notifyListeners();
  }

  Future<void> setSystemTheme(bool useSystem) async {
    _useSystemTheme = useSystem;
    if (_useSystemTheme) {
      // When enabling system theme, set it to current system brightness
      final systemBrightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;
      _isDarkMode = systemBrightness == Brightness.dark;
    }
    if (_prefs != null) {
      await _prefs!.setBool(_systemThemeKey, _useSystemTheme);
    }
    notifyListeners();
  }
}
