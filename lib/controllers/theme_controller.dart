import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  final _key = 'theme_mode_preference';

  // ប្រើ String ដើម្បីផ្ទុកជម្រើសទាំង ៣ ('system', 'light', 'dark')
  var currentTheme = 'system'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadThemeFromPrefs();
  }

  // អនុគមន៍សម្រាប់ទាញយក ThemeMode ទៅប្រើប្រាស់ក្នុង GetMaterialApp
  ThemeMode get themeMode {
    if (currentTheme.value == 'light') return ThemeMode.light;
    if (currentTheme.value == 'dark') return ThemeMode.dark;
    return ThemeMode.system; // ដើរតាមទូរស័ព្ទ
  }

  // អនុគមន៍សម្រាប់ប្តូរ Theme
  void setThemeMode(String mode) async {
    currentTheme.value = mode;

    // ប្រាប់ GetX ឱ្យប្តូរ Theme ភ្លាមៗ
    Get.changeThemeMode(themeMode);

    // រក្សាទុកជម្រើសចូល SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, mode);
  }

  Future<void> _loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    currentTheme.value = prefs.getString(_key) ?? 'system';
  }
}
