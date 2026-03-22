import 'package:flutter/material.dart';
import 'package:get/get.dart';
// 🌟 Import ThemeController ជំនួស ThemeProvider
import 'package:jobber_city_app/controllers/theme_controller.dart';

enum ThemeOption { light, dark, system }

class ThemeModeScreen extends StatelessWidget {
  const ThemeModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 ទាញយក ThemeController
    final themeCtrl = Get.find<ThemeController>();

    // ប្រើ Obx ជំនួស Consumer ដើម្បីឱ្យ Screen នេះ Rebuild ពេល Theme ប្តូរ
    return Obx(() {
      final isDark = Theme.of(context).brightness == Brightness.dark;

      // 🌟 បំប្លែងតម្លៃ String ពី Controller ទៅជា Enum
      ThemeOption currentTheme;
      if (themeCtrl.currentTheme.value == 'light') {
        currentTheme = ThemeOption.light;
      } else if (themeCtrl.currentTheme.value == 'dark') {
        currentTheme = ThemeOption.dark;
      } else {
        currentTheme = ThemeOption.system;
      }

      final scaffoldBg = isDark
          ? const Color(0xFF14161F)
          : const Color(0xFFF5F7FA);
      final appBarBg = isDark ? const Color(0xFF14161F) : Colors.white;
      final titleColor = isDark ? Colors.white : const Color(0xFF111827);
      final divider = isDark
          ? const Color(0xFF2C2F3E)
          : const Color(0xFFE5E7EB);
      final subColor = isDark
          ? const Color(0xFF8A94A6)
          : const Color(0xFF6B7280);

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
          title: Text(
            'Appearance',
            style: TextStyle(
              color: titleColor,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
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
              const SizedBox(height: 8),
              Text(
                'Appearance Sub',
                style: TextStyle(fontSize: 14, color: subColor, height: 1.5),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  _ThemeCard(
                    option: ThemeOption.light,
                    selected: currentTheme,
                    onTap: () =>
                        _selectTheme(context, themeCtrl, ThemeOption.light),
                  ),
                  const SizedBox(width: 12),
                  _ThemeCard(
                    option: ThemeOption.dark,
                    selected: currentTheme,
                    onTap: () =>
                        _selectTheme(context, themeCtrl, ThemeOption.dark),
                  ),
                  const SizedBox(width: 12),
                  _ThemeCard(
                    option: ThemeOption.system,
                    selected: currentTheme,
                    onTap: () =>
                        _selectTheme(context, themeCtrl, ThemeOption.system),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              _InfoBanner(
                option: currentTheme,
                isDark: isDark,
                divider: divider,
                subColor: subColor,
                titleColor: titleColor,
              ),
            ],
          ),
        ),
      );
    });
  }

  // 🌟 អនុគមន៍ថ្មីសម្រាប់ប្តូរ Theme តាមរយៈ Controller
  void _selectTheme(
    BuildContext context,
    ThemeController controller,
    ThemeOption option,
  ) {
    switch (option) {
      case ThemeOption.light:
        controller.setThemeMode('light');
        break;
      case ThemeOption.dark:
        controller.setThemeMode('dark');
        break;
      case ThemeOption.system:
        controller.setThemeMode('system');
        break;
    }

    if (context.mounted) {
      String msg = option == ThemeOption.system
          ? 'System Default'
          : option == ThemeOption.light
          ? 'Light Mode'
          : 'Dark Mode';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: const Color(0xFF246BFD), // ពណ៌ Primary របស់អ្នក
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

// ─── Theme Card ────────────────────────────────────────────────────────────────

class _ThemeCard extends StatelessWidget {
  final ThemeOption option;
  final ThemeOption selected;
  final VoidCallback onTap;

  const _ThemeCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  String get _labelKey {
    switch (option) {
      case ThemeOption.light:
        return 'Light Mode';
      case ThemeOption.dark:
        return 'Dark Mode';
      case ThemeOption.system:
        return 'System Default';
    }
  }

  IconData get _icon {
    switch (option) {
      case ThemeOption.light:
        return Icons.wb_sunny_rounded;
      case ThemeOption.dark:
        return Icons.nightlight_round;
      case ThemeOption.system:
        return Icons.brightness_auto_rounded;
    }
  }

  Color get _mockBg => option == ThemeOption.light
      ? const Color(0xFFF5F7FA)
      : option == ThemeOption.dark
      ? const Color(0xFF14161F)
      : const Color(0xFF246BFD);

  Color get _mockCard => option == ThemeOption.system
      ? Colors.white.withOpacity(0.15)
      : option == ThemeOption.dark
      ? const Color(0xFF1E2130)
      : Colors.white;

  Color get _mockText =>
      option == ThemeOption.light ? const Color(0xFF111827) : Colors.white;

  Color get _mockSub => option == ThemeOption.light
      ? const Color(0xFF9CA3AF)
      : option == ThemeOption.dark
      ? const Color(0xFF5A6478)
      : Colors.white.withOpacity(0.6);

  @override
  Widget build(BuildContext context) {
    final isSelected = option == selected;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final borderColor = isSelected
        ? const Color(0xFF246BFD)
        : isDark
        ? const Color(0xFF2C2F3E)
        : const Color(0xFFE5E7EB);
    final cardBg = isDark ? const Color(0xFF1E2130) : Colors.white;
    final labelColor = isDark ? Colors.white : const Color(0xFF111827);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: isSelected ? 2 : 0.5),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: const Color(0xFF246BFD).withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(14),
                ),
                child: Container(
                  height: 110,
                  color: _mockBg,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 20,
                            height: 4,
                            decoration: BoxDecoration(
                              color: _mockText,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: _mockText.withOpacity(0.3),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _mockRow(),
                      const SizedBox(height: 6),
                      _mockRow(shortWidth: 40),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Icon(
                      _icon,
                      size: 14,
                      color: isSelected
                          ? const Color(0xFF246BFD)
                          : isDark
                          ? const Color(0xFF8A94A6)
                          : const Color(0xFF9CA3AF),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        _labelKey,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isSelected
                              ? const Color(0xFF246BFD)
                              : labelColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF246BFD)
                            : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF246BFD)
                              : isDark
                              ? const Color(0xFF3A3F52)
                              : const Color(0xFFD1D5DB),
                          width: 1.5,
                        ),
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              size: 8,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mockRow({double shortWidth = 50}) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: _mockCard,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: _mockText.withOpacity(0.15),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 5,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _mockText,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  height: 4,
                  width: shortWidth,
                  decoration: BoxDecoration(
                    color: _mockSub,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Info Banner ───────────────────────────────────────────────────────────────

class _InfoBanner extends StatelessWidget {
  final ThemeOption option;
  final bool isDark;
  final Color divider;
  final Color subColor;
  final Color titleColor;

  const _InfoBanner({
    required this.option,
    required this.isDark,
    required this.divider,
    required this.subColor,
    required this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    late String title, desc;
    late IconData icon;

    switch (option) {
      case ThemeOption.light:
        title = 'Light Mode';
        desc = 'Light Desc';
        icon = Icons.wb_sunny_rounded;
        break;
      case ThemeOption.dark:
        title = 'Dark Mode';
        desc = 'Dark Desc';
        icon = Icons.nightlight_round;
        break;
      case ThemeOption.system:
        title = 'System Default';
        desc = 'System Desc';
        icon = Icons.brightness_auto_rounded;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2130) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: divider, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF246BFD).withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF246BFD), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  desc,
                  style: TextStyle(fontSize: 13, color: subColor, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
