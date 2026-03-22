// lib/screens/employer/employer_profile_screen.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/post_job_controller.dart';
import 'package:jobber_city_app/controllers/theme_controller.dart'; // 🌟 Import ThemeController
import 'package:jobber_city_app/screens/find_employee_screen/edit_employer_profile_screen.dart';

class EmployerProfileScreen extends StatefulWidget {
  const EmployerProfileScreen({super.key});

  @override
  State<EmployerProfileScreen> createState() => _EmployerProfileScreenState();
}

class _EmployerProfileScreenState extends State<EmployerProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final AuthController _authCtrl = Get.find<AuthController>();
  final PostJobController _jobCtrl = Get.find<PostJobController>();

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  Widget _buildCompanyLogo(String? path, bool isDark) {
    if (path == null || path.isEmpty) {
      return Icon(
        Icons.business_rounded,
        size: 36,
        color: isDark ? Colors.white70 : const Color(0xFF2E5BFF),
      );
    }
    if (path.startsWith('http')) {
      return Image.network(path, fit: BoxFit.cover);
    } else {
      return Image.file(
        File(path),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Icon(
          Icons.business_rounded,
          size: 36,
          color: isDark ? Colors.white70 : const Color(0xFF2E5BFF),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color scaffoldBg = Theme.of(
      context,
    ).scaffoldBackgroundColor; // 🌟 ប្រើ Theme
    final Color cardBg = Theme.of(context).cardColor; // 🌟 ប្រើ Theme

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: Obx(() {
            final profile = _authCtrl.profileData.value;
            final myJobs = _jobCtrl.myPostedJobs;

            final String companyName =
                profile?.companyName ?? profile?.firstName ?? 'Your Company';
            final String website = profile?.website ?? 'www.yourcompany.com';
            final String about =
                profile?.aboutCompany ??
                profile?.position ??
                'No description provided.';

            List<Map<String, String>> contactList = [];
            if (profile?.email?.isNotEmpty ?? false) {
              contactList.add({'type': 'Email', 'value': profile!.email!});
            }
            if (profile?.phone?.isNotEmpty ?? false) {
              contactList.add({'type': 'Phone', 'value': profile!.phone!});
            }
            if (profile?.telegram?.isNotEmpty ?? false) {
              contactList.add({
                'type': 'Telegram',
                'value': profile!.telegram!,
              });
            }

            final int totalJobs = myJobs.length;
            final int totalVacancies = myJobs.fold<int>(
              0,
              (sum, j) => sum + j.vacancy,
            );

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  backgroundColor: isDark
                      ? const Color(0xFF1A3A8F)
                      : const Color(0xFF2E5BFF),
                  surfaceTintColor: Colors.transparent,
                  automaticallyImplyLeading: false,
                  actions: [
                    GestureDetector(
                      onTap: () =>
                          Get.to(() => const EditEmployerProfileScreen()),
                      child: Container(
                        margin: const EdgeInsets.only(right: 16),
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.black26
                              : Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.edit_outlined,
                          size: 18,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF2E5BFF),
                        ),
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isDark
                              ? [
                                  const Color(0xFF0D1B3E),
                                  const Color(0xFF1A3A8F),
                                ]
                              : [
                                  const Color(0xFF1A3A8F),
                                  const Color(0xFF2E5BFF),
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 24),
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: cardBg,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(
                                      isDark ? 0.4 : 0.15,
                                    ),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: _buildCompanyLogo(
                                    profile?.photoUrl,
                                    isDark,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              companyName,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              website,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            _ProfileStat(
                              value: '$totalJobs',
                              label: 'Jobs',
                              color: const Color(0xFF2E5BFF),
                              isDark: isDark,
                            ),
                            const SizedBox(width: 12),
                            _ProfileStat(
                              value: '0',
                              label: 'Applicants',
                              color: const Color(0xFFFFA000),
                              isDark: isDark,
                            ),
                            const SizedBox(width: 12),
                            _ProfileStat(
                              value: '$totalVacancies',
                              label: 'Vacancies',
                              color: const Color(0xFF16A34A),
                              isDark: isDark,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _ProfileSection(
                          title: 'About Company',
                          isDark: isDark,
                          child: Text(
                            about,
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark
                                  ? Colors.white70
                                  : const Color(0xFF555555),
                              height: 1.6,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _ProfileSection(
                          title: 'Contact Information',
                          isDark: isDark,
                          child: contactList.isEmpty
                              ? const Text(
                                  "No contact info.",
                                  style: TextStyle(color: Colors.grey),
                                )
                              : Column(
                                  children: contactList
                                      .map(
                                        (c) => _ContactRow(
                                          contact: c,
                                          isDark: isDark,
                                        ),
                                      )
                                      .toList(),
                                ),
                        ),
                        const SizedBox(height: 20),
                        _ProfileSection(
                          title: 'Active Positions',
                          isDark: isDark,
                          child: myJobs.isEmpty
                              ? const Text(
                                  "No active positions.",
                                  style: TextStyle(color: Colors.grey),
                                )
                              : Column(
                                  children: myJobs
                                      .map(
                                        (j) => _ActiveJobRow(
                                          jobTitle: j.jobTitle,
                                          timeType: j.timeType,
                                          isActive: true,
                                          isDark: isDark,
                                        ),
                                      )
                                      .toList(),
                                ),
                        ),
                        const SizedBox(height: 20),
                        _SettingsSection(isDark: isDark), // 🌟 ផ្នែក Settings
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ── Profile Stat Widget ──────────────────────────────────────────
class _ProfileStat extends StatelessWidget {
  final String value, label;
  final Color color;
  final bool isDark;
  const _ProfileStat({
    required this.value,
    required this.label,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isDark
              ? Theme.of(context).dividerColor.withOpacity(0.05)
              : const Color(0xFFF8F9FF), // 🌟
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark ? Colors.white10 : const Color(0xFFEEEEEE),
          ),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white : color, // 🌟
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isDark ? Colors.white38 : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Profile Section Wrapper ─────────────────────────────────────
class _ProfileSection extends StatelessWidget {
  final String title;
  final Widget child;
  final bool isDark;
  const _ProfileSection({
    required this.title,
    required this.child,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // 🌟
        borderRadius: BorderRadius.circular(18),
        border: isDark ? Border.all(color: Colors.white10) : null, // 🌟
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05), // 🌟
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

// ── Contact Row ────────────────────────────────────────────────
class _ContactRow extends StatelessWidget {
  final Map<String, String> contact;
  final bool isDark;
  const _ContactRow({required this.contact, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.03)
            : const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            size: 18,
            color: isDark ? Colors.white54 : Colors.blue,
          ),
          const SizedBox(width: 12),
          Text(
            contact['value'] ?? '',
            style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
          ),
        ],
      ),
    );
  }
}

// ── Active Job Row ─────────────────────────────────────────────
class _ActiveJobRow extends StatelessWidget {
  final String jobTitle, timeType;
  final bool isActive, isDark;
  const _ActiveJobRow({
    required this.jobTitle,
    required this.timeType,
    required this.isActive,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              jobTitle,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isActive
                  ? Colors.green.withOpacity(isDark ? 0.2 : 0.1) // 🌟
                  : Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isActive ? 'Active' : 'Closed',
              style: TextStyle(
                color: isDark ? Colors.greenAccent : Colors.green, // 🌟
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Settings Section ───────────────────────────────────────────
class _SettingsSection extends StatelessWidget {
  final bool isDark;
  const _SettingsSection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return _ProfileSection(
      title: 'Settings',
      isDark: isDark,
      child: Column(
        children: [
          // 🌟 ទី ១: ប៊ូតុង Theme
          _buildTile(
            context,
            icon: Icons.brightness_6_rounded,
            title: "App Theme",
            color: Theme.of(context).iconTheme.color!,
            onTap: () => _showThemeBottomSheet(context),
          ),
          Divider(
            color: Theme.of(
              context,
            ).dividerColor.withOpacity(isDark ? 0.1 : 0.5),
            height: 1,
          ),
          // 🌟 ទី ២: ប៊ូតុង Logout
          _buildTile(
            context,
            icon: Icons.logout_rounded,
            title: "Sign Out",
            color: Colors.redAccent,
            onTap: () => _showLogoutDialog(),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: title == 'Sign Out'
              ? color
              : Theme.of(context).textTheme.bodyLarge?.color,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 14,
        color: Colors.grey,
      ),
    );
  }

  // 🌟 មុខងារបង្ហាញ Bottom Sheet សម្រាប់រើស Theme
  void _showThemeBottomSheet(BuildContext context) {
    final themeCtrl = Get.find<ThemeController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Select Theme",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.titleLarge?.color,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => Column(
                  children: [
                    _ThemeOptionTile(
                      title: "System Default",
                      icon: Icons.phone_android_rounded,
                      value: 'system',
                      groupValue: themeCtrl.currentTheme.value,
                      onChanged: (val) {
                        themeCtrl.setThemeMode(val!);
                        Navigator.pop(context);
                      },
                    ),
                    _ThemeOptionTile(
                      title: "Light Mode",
                      icon: Icons.light_mode_rounded,
                      value: 'light',
                      groupValue: themeCtrl.currentTheme.value,
                      onChanged: (val) {
                        themeCtrl.setThemeMode(val!);
                        Navigator.pop(context);
                      },
                    ),
                    _ThemeOptionTile(
                      title: "Dark Mode",
                      icon: Icons.dark_mode_rounded,
                      value: 'dark',
                      groupValue: themeCtrl.currentTheme.value,
                      onChanged: (val) {
                        themeCtrl.setThemeMode(val!);
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLogoutDialog() {
    Get.defaultDialog(
      title: "Logout",
      middleText: "Are you sure you want to sign out?",
      textConfirm: "Sign Out",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      cancelTextColor: Colors.redAccent,
      titleStyle: const TextStyle(fontWeight: FontWeight.bold),
      onConfirm: () {
        Get.back(); // បិទ Dialog
        Get.find<AuthController>().logout();
      },
    );
  }
}

// 🌟 Widget ជំនួយសម្រាប់ជម្រើស Theme នីមួយៗ
class _ThemeOptionTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const _ThemeOptionTile({
    required this.title,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;
    final primaryColor = Theme.of(context).primaryColor;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? primaryColor.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected
              ? primaryColor.withOpacity(0.5)
              : Colors.transparent,
        ),
      ),
      child: RadioListTile<String>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        activeColor: primaryColor,
        title: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? primaryColor : Theme.of(context).hintColor,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected
                    ? primaryColor
                    : Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
