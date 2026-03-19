import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─────────────────────────────────────────────────────────────
// Enum
// ─────────────────────────────────────────────────────────────
enum AppLanguage { english, khmer }

// ─────────────────────────────────────────────────────────────
// Controller
// Put this class in: lib/controllers/language_controller.dart
// ─────────────────────────────────────────────────────────────

/// Key used to persist the chosen language across restarts.
const String _kLangKey = 'selected_language';
// Saved values:  'en'  →  English   |   'km'  →  Khmer

class LanguageController extends GetxController {
  final Rx<AppLanguage> selected = AppLanguage.english.obs;

  // ── Runs once when the controller is first created ────────
  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }

  /// Reads SharedPreferences and applies the saved locale.
  /// Falls back to English if nothing was saved yet.
  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_kLangKey) ?? 'en';

    if (saved == 'km') {
      selected.value = AppLanguage.khmer;
      Get.updateLocale(const Locale('km', 'KH'));
    } else {
      selected.value = AppLanguage.english;
      Get.updateLocale(const Locale('en', 'US'));
    }
    update(); // notify all GetBuilder listeners
  }

  /// Changes the locale AND persists the choice so it survives restarts.
  Future<void> select(AppLanguage lang) async {
    selected.value = lang;
    final prefs = await SharedPreferences.getInstance();

    switch (lang) {
      case AppLanguage.english:
        await prefs.setString(_kLangKey, 'en');
        Get.updateLocale(const Locale('en', 'US'));
        break;
      case AppLanguage.khmer:
        await prefs.setString(_kLangKey, 'km');
        Get.updateLocale(const Locale('km', 'KH'));
        break;
    }
  }
}

// ─────────────────────────────────────────────────────────────
// Screen
// ─────────────────────────────────────────────────────────────
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // permanent: true keeps the controller (and its state) alive
    // across navigation so it is never recreated from scratch.
    final ctrl = Get.put(LanguageController(), permanent: true);

    // ── Colour tokens ──────────────────────────────────────
    final scaffoldBg = isDark
        ? const Color(0xFF14161F)
        : const Color(0xFFF5F7FA);
    final appBarBg = isDark ? const Color(0xFF14161F) : Colors.white;
    final titleColor = isDark ? Colors.white : const Color(0xFF111827);
    final subColor = isDark ? const Color(0xFF8A94A6) : const Color(0xFF6B7280);
    final divider = isDark ? const Color(0xFF2C2F3E) : const Color(0xFFE5E7EB);
    final cardBg = isDark ? const Color(0xFF1E2130) : Colors.white;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: appBarBg,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: titleColor,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Obx(() {
          ctrl.selected.value; // touch observable → rebuild on locale change
          return Text(
            'language_title'.tr,
            style: TextStyle(
              color: titleColor,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          );
        }),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 0.5, color: divider),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),

            // ── Subtitle ───────────────────────────────────
            Obx(() {
              ctrl.selected.value;
              return Text(
                'language_subtitle'.tr,
                style: TextStyle(fontSize: 14, color: subColor, height: 1.4),
              );
            }),
            const SizedBox(height: 24),

            // ── Language tiles ─────────────────────────────
            Obx(
              () => Container(
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: divider, width: 0.5),
                ),
                child: Column(
                  children: [
                    _LanguageTile(
                      language: AppLanguage.english,
                      selected: ctrl.selected.value,
                      onTap: () => ctrl.select(AppLanguage.english),
                      isDark: isDark,
                      divider: divider,
                      titleColor: titleColor,
                      subColor: subColor,
                      isLast: false,
                    ),
                    Divider(
                      height: 0,
                      thickness: 0.5,
                      color: divider,
                      indent: 70,
                      endIndent: 20,
                    ),
                    _LanguageTile(
                      language: AppLanguage.khmer,
                      selected: ctrl.selected.value,
                      onTap: () => ctrl.select(AppLanguage.khmer),
                      isDark: isDark,
                      divider: divider,
                      titleColor: titleColor,
                      subColor: subColor,
                      isLast: true,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // ── Info banner ────────────────────────────────
            Obx(
              () => _InfoBanner(
                language: ctrl.selected.value,
                isDark: isDark,
                cardBg: cardBg,
                divider: divider,
                titleColor: titleColor,
                subColor: subColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Language tile
// ─────────────────────────────────────────────────────────────
class _LanguageTile extends StatelessWidget {
  final AppLanguage language;
  final AppLanguage selected;
  final VoidCallback onTap;
  final bool isDark;
  final Color divider;
  final Color titleColor;
  final Color subColor;
  final bool isLast;

  const _LanguageTile({
    required this.language,
    required this.selected,
    required this.onTap,
    required this.isDark,
    required this.divider,
    required this.titleColor,
    required this.subColor,
    required this.isLast,
  });

  bool get isSelected => language == selected;

  String get _flag {
    switch (language) {
      case AppLanguage.english:
        return '🇺🇸';
      case AppLanguage.khmer:
        return '🇰🇭';
    }
  }

  String get _name {
    switch (language) {
      case AppLanguage.english:
        return 'lang_english'.tr;
      case AppLanguage.khmer:
        return 'lang_khmer'.tr;
    }
  }

  String get _nativeName {
    switch (language) {
      case AppLanguage.english:
        return 'lang_english_native'.tr;
      case AppLanguage.khmer:
        return 'lang_khmer_native'.tr;
    }
  }

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF246BFD);
    final mutedIcon = isDark
        ? const Color(0xFF3A3F52)
        : const Color(0xFFD1D5DB);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? accent.withOpacity(0.06) : Colors.transparent,
          borderRadius: BorderRadius.vertical(
            top: language == AppLanguage.english
                ? const Radius.circular(20)
                : Radius.zero,
            bottom: isLast ? const Radius.circular(20) : Radius.zero,
          ),
        ),
        child: Row(
          children: [
            // Flag in a circle
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF262A3A)
                    : const Color(0xFFF3F4F6),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? accent.withOpacity(0.4)
                      : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(_flag, style: const TextStyle(fontSize: 24)),
              ),
            ),
            const SizedBox(width: 14),

            // Name + subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: isSelected ? accent : titleColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _nativeName,
                    style: TextStyle(fontSize: 13, color: subColor),
                  ),
                ],
              ),
            ),

            // Radio circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? accent : Colors.transparent,
                border: Border.all(
                  color: isSelected ? accent : mutedIcon,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check_rounded,
                      size: 13,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Info banner
// ─────────────────────────────────────────────────────────────
class _InfoBanner extends StatelessWidget {
  final AppLanguage language;
  final bool isDark;
  final Color cardBg;
  final Color divider;
  final Color titleColor;
  final Color subColor;

  const _InfoBanner({
    required this.language,
    required this.isDark,
    required this.cardBg,
    required this.divider,
    required this.titleColor,
    required this.subColor,
  });

  String get _flag {
    switch (language) {
      case AppLanguage.english:
        return '🇺🇸';
      case AppLanguage.khmer:
        return '🇰🇭';
    }
  }

  String get _title {
    switch (language) {
      case AppLanguage.english:
        return 'lang_selected_en'.tr;
      case AppLanguage.khmer:
        return 'lang_selected_km'.tr;
    }
  }

  String get _description {
    switch (language) {
      case AppLanguage.english:
        return 'lang_desc_en'.tr;
      case AppLanguage.khmer:
        return 'lang_desc_km'.tr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(anim),
          child: child,
        ),
      ),
      child: Container(
        key: ValueKey(language),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: divider, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF246BFD).withOpacity(0.10),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(_flag, style: const TextStyle(fontSize: 24)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _description,
                    style: TextStyle(
                      fontSize: 13,
                      color: subColor,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
