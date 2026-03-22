import 'package:flutter/material.dart';
import 'package:get/get.dart';
// 🌟 ១. លុប provider ទាំង ២ ចោល ហើយ Import ThemeController ជំនួសវិញ
import 'package:jobber_city_app/controllers/theme_controller.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

// ─── Same adaptive tokens as ProfileScreen ────────────────────
class _Tok {
  // ប្តូរទៅ 0xFF121212 ដើម្បីបានផ្ទៃពណ៌ប្រផេះងងឹតខ្លាំង (ស្តង់ដារ Dark Mode)
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;

  // ប្តូរទៅ 0xFF1E1E1E សម្រាប់ផ្ទៃ Card
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;

  // ប្តូរទៅ 0xFF2C2C2C សម្រាប់ផ្ទៃប៊ូតុង ឬ Element តូចៗ
  static Color surfaceEl(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF7F8FC);

  // ប្តូរទៅ 0xFF383838 សម្រាប់បន្ទាត់គែម
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFEBEDF5);

  // ពណ៌អក្សរធំៗ ដាក់ពណ៌ស ពេល Dark Mode
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF0F0F0F);

  // ពណ៌អក្សរតូចៗ (ប្រផេះសុទ្ធ គ្មានលាយបៃតង)
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF4A4A4A);

  // ពណ៌អក្សរព្រាលៗ (ប្រផេះសុទ្ធ)
  static Color muted(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFF8A8A8A);

  // ពណ៌ខៀវ (រក្សាដដែលព្រោះវាស្អាតហើយ)
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  static Color accentLt(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF5B7FFF);

  // បន្ទាត់ខណ្ឌចែក
  static Color divider(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFEBEDF5);

  // អក្សរចំណងជើង Section
  static Color sectionLabel(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFF8A8A8A);

  // ពណ៌ Icon សញ្ញាព្រួញ (Arrow)
  static Color arrowIcon(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFFB0B8CC);
}

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  // 🌟 ២. ទាញយក ThemeController មកប្រើប្រាស់
  final ThemeController themeCtrl = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark),
      extendBodyBehindAppBar: false,
      // ── AppBar — matches ProfileScreen top-bar style ───────
      appBar: AppBar(
        backgroundColor: _Tok.scaffoldBg(isDark),
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: _Tok.surfaceEl(isDark),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _Tok.border(isDark), width: 0.75),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 15,
                color: _Tok.ink(isDark),
              ),
            ),
          ),
        ),
        title: Text(
          'Settings'.tr,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 20,
            color: _Tok.ink(isDark),
            letterSpacing: -0.4,
          ),
        ),
        centerTitle: true,
        // Hairline bottom border — matches ProfileScreen appBar
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: _Tok.divider(isDark)),
        ),
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // ── Profile completion card ──────────────────
              _ProfileCompletedCard(isDark: isDark),

              const SizedBox(height: 8),

              // ── Job seeking status ───────────────────────
              _SettingItem(
                title: 'Job Seeking Status',
                iconPath: AssetIcon.darkMode,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.jobSeekingStatus),
                isDark: isDark,
              ),

              _SectionDivider(isDark: isDark),
              _SectionHeader(title: 'Account Section ', isDark: isDark),

              _SettingItem(
                title: 'Personal Info',
                iconPath: AssetIcon.personalInfo,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.personalInfo),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'Linked Accounts',
                iconPath: AssetIcon.linkedAccounts,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.linkededAccount),
                isDark: isDark,
              ),

              _SectionDivider(isDark: isDark),
              _SectionHeader(title: 'General Section'.tr, isDark: isDark),

              _SettingItem(
                title: 'Notification',
                iconPath: AssetIcon.notifications,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.notificationSettingScreen,
                ),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'Application Issues',
                iconPath: AssetIcon.applicationIssues,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.applicationIssues),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'Security',
                iconPath: AssetIcon.security,
                onTap: () => Navigator.pushNamed(context, AppRoutes.security),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'Language',
                iconPath: AssetIcon.language,
                onTap: () => Navigator.pushNamed(context, AppRoutes.language),
                isDark: isDark,
              ),

              // 🌟 ៣. កែប្រែ Appearance មកប្រើ Obx និងហៅ BottomSheet ជំនួសការប្តូរ Route
              _SettingItem(
                title: 'Appearance',
                iconPath: AssetIcon.darkMode,
                onTap: () =>
                    Get.toNamed(AppRoutes.themeMode), // ត្រលប់ទៅប្រើ Route វិញ
                isDark: isDark,
              ),

              _SettingItem(
                title: 'Help Center',
                iconPath: AssetIcon.helpCenter,
                onTap: () => Navigator.pushNamed(context, AppRoutes.helpCenter),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'Invite Friends',
                iconPath: AssetIcon.inviteFriends,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.inviteFriends),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'Rate Us',
                iconPath: AssetIcon.rateUs,
                onTap: () => Navigator.pushNamed(context, AppRoutes.rateUs),
                isDark: isDark,
              ),

              _SectionDivider(isDark: isDark),
              _SectionHeader(title: 'about_section'.tr, isDark: isDark),

              _SettingItem(
                title: 'Privacy Policy',
                iconPath: AssetIcon.privacyPolicy,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.privacyPolicy),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'Terms of Service',
                iconPath: AssetIcon.termsOfService,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.termsOfService),
                isDark: isDark,
              ),
              _SettingItem(
                title: 'About Us',
                iconPath: AssetIcon.aboutUs,
                onTap: () => Navigator.pushNamed(context, AppRoutes.aboutUs),
                isDark: isDark,
              ),

              _SectionDivider(isDark: isDark),

              // Danger items
              _SettingItem(
                title: 'Deactivate Account',
                iconPath: AssetIcon.deactivateMyAccount,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.deactivateAccount),
                isDark: isDark,
                isDanger: true,
              ),
              _SettingItem(
                title: 'Logout',
                iconPath: AssetIcon.logout,
                onTap: () => _showLogoutDialog(),
                isDark: isDark,
                isDanger: true,
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // 🌟 ៤. បង្កើត BottomSheet សម្រាប់ជ្រើសរើស Appearance

  void _showLogoutDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Get.dialog(
      AlertDialog(
        backgroundColor: _Tok.surface(isDark),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.logout, color: Colors.redAccent),
            const SizedBox(width: 10),
            Text(
              'confirm_logout'.tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: _Tok.ink(isDark),
              ),
            ),
          ],
        ),
        content: Text(
          'logout_message'.tr,
          style: TextStyle(fontSize: 16, height: 1.4, color: _Tok.sub(isDark)),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'cancel'.tr,
              style: TextStyle(
                color: _Tok.muted(isDark),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Get.back();
              // Get.find<AuthController>().logout();
              Navigator.pushNamed(context, AppRoutes.LoginScreen);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'logout'.tr,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Profile Completed Card ───────────────────────────────────
// Same card, now dark-mode adaptive
class _ProfileCompletedCard extends StatelessWidget {
  final bool isDark;
  const _ProfileCompletedCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final accent = _Tok.accent(isDark);
    final accentLt = _Tok.accentLt(isDark);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent, accentLt],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(isDark ? 0.35 : 0.28),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Progress ring
          const Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  value: 0.95,
                  strokeWidth: 4,
                  backgroundColor: Colors.white24,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
              Text(
                '95%',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile Completed'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Profile Completed Description'.tr,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    height: 1.4,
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

// ─── Setting Item ─────────────────────────────────────────────
class _SettingItem extends StatelessWidget {
  final String title;
  final String iconPath;
  final String? subtitle;
  final VoidCallback onTap;
  final bool isDark;
  final bool isDanger;

  const _SettingItem({
    required this.title,
    required this.iconPath,
    required this.onTap,
    required this.isDark,
    this.subtitle,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isDanger ? Colors.redAccent : _Tok.accent(isDark);
    final surface = _Tok.surface(isDark);
    final border = _Tok.border(isDark);
    final ink = isDanger ? Colors.redAccent : _Tok.ink(isDark);
    final arrow = isDanger ? Colors.redAccent : _Tok.arrowIcon(isDark);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border, width: isDark ? 0.75 : 1.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.28 : 0.032),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon pill — same as ProfileScreen
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accent.withOpacity(isDark ? 0.14 : 0.08),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Center(
                child: Image.asset(
                  iconPath,
                  width: 22,
                  height: 22,
                  color: accent,
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.settings_outlined, size: 20, color: accent),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // Title
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: ink,
                  letterSpacing: -0.1,
                ),
              ),
            ),

            // Optional subtitle (e.g. Appearance)
            if (subtitle != null) ...[
              Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: _Tok.muted(isDark),
                ),
              ),
              const SizedBox(width: 6),
            ],

            // Arrow
            Icon(Icons.arrow_forward_ios_rounded, size: 13, color: arrow),
          ],
        ),
      ),
    );
  }
}

// ─── Section Header ───────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final bool isDark;
  const _SectionHeader({required this.title, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: _Tok.sectionLabel(isDark),
          ),
        ),
      ),
    );
  }
}

// ─── Section Divider ──────────────────────────────────────────
class _SectionDivider extends StatelessWidget {
  final bool isDark;
  const _SectionDivider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.75,
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: _Tok.divider(isDark),
    );
  }
}
