import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

// ─── Shared adaptive tokens ───────────────────────────────────
// Pass [isDark] to get the right value. Zero layout is changed —
// only colour values swap.
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF0F1014) : Colors.white;
  static Color surface(bool d) => d ? const Color(0xFF16181E) : Colors.white;
  static Color surfaceEl(bool d) =>
      d ? const Color(0xFF1C1F2A) : const Color(0xFFF7F8FC);
  static Color border(bool d) =>
      d ? const Color(0xFF252836) : const Color(0xFFEBEDF5);
  static Color ink(bool d) =>
      d ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F);
  static Color sub(bool d) =>
      d ? const Color(0xFF8B93B0) : const Color(0xFF4A4A4A);
  static Color muted(bool d) =>
      d ? const Color(0xFF5A6285) : const Color(0xFF8A8A8A);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  static Color accentLt(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF5B7FFF);
  static Color avatarBg(bool d) =>
      d ? const Color(0xFF1E2235) : const Color(0xFFEAEEFF);
  static Color iconPill(bool d) =>
      d ? const Color(0xFF1A2040) : Colors.transparent; // handled via opacity
  static Color addPill(bool d) =>
      d ? const Color(0xFF1A2040) : Colors.transparent;

  // Warning nudge (position missing)
  static Color warnBg(bool d) =>
      d ? const Color(0xFF2A1F0A) : const Color(0xFFFFF7E6);
  static Color warnBorder(bool d) => d
      ? const Color(0xFFFFB020).withOpacity(0.25)
      : const Color(0xFFFFB020).withOpacity(0.35);
  static Color warnText(bool d) =>
      d ? const Color(0xFFFFB74D) : const Color(0xFFB45309);
  static Color warnIcon(bool d) =>
      d ? const Color(0xFFFFB74D) : const Color(0xFFB45309);

  // Completion nudge
  static Color nudgeBg(bool d) =>
      d ? const Color(0xFF0E1535) : Colors.transparent; // handled via opacity
  static Color nudgeBorder(bool d) => d
      ? const Color(0xFF6B94FF).withOpacity(0.22)
      : const Color(0xFF2E5BFF).withOpacity(0.12);
  static Color nudgeText(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF2E5BFF);
}

// ─── Screen ───────────────────────────────────────────────────
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _firstName = 'Andrew';
  String _middleName = '';
  String _lastName = 'Ainsley';
  String? _position = 'UI/UX Designer at Paypal Inc.';
  String? _avatarPath;

  void _navigateToEditProfile() async {
    final result = await Navigator.of(context, rootNavigator: true).pushNamed(
      AppRoutes.editProfile,
      arguments: {
        'firstName': _firstName,
        'middleName': _middleName,
        'lastName': _lastName,
        'position': _position,
        'avatarPath': _avatarPath,
      },
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _firstName = result['firstName'] ?? _firstName;
        _middleName = result['middleName'] ?? _middleName;
        _lastName = result['lastName'] ?? _lastName;
        _position = result['position'] ?? _position;
        _avatarPath = result['avatarPath'];
      });
    }
  }

  ImageProvider? _getAvatarImage(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http') || path.startsWith('https'))
      return NetworkImage(path);
    return FileImage(File(path));
  }

  // iconBuilder now receives isDark so it can tint correctly
  Widget _buildAssetIcon(String path, double size, bool isDark) {
    final tint = _Tok.accent(isDark);
    return Image(
      image: AssetImage(path),
      width: size,
      height: size,
      color: tint,
      errorBuilder: (_, __, ___) =>
          Icon(Icons.image_not_supported_outlined, size: size, color: tint),
    );
  }

  final List<Map<String, dynamic>> _profileData = [
    {
      'icons': AssetIcon.profileFilled,
      'title': 'Contact Information',
      'size': 22.0,
      'route': AppRoutes.editContactInfo,
    },
    {
      'icons': AssetIcon.summary,
      'title': 'Summary',
      'size': 22.0,
      'route': AppRoutes.summary,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'Expected Salary',
      'size': 22.0,
      'route': AppRoutes.exectedSalary,
    },
    {
      'icons': AssetIcon.employer,
      'title': 'Work Experience',
      'size': 22.0,
      'route': AppRoutes.workExperience,
    },
    {
      'icons': AssetIcon.education,
      'title': 'Education',
      'size': 22.0,
      'route': AppRoutes.education,
    },
    {
      'icons': AssetIcon.projects,
      'title': 'Projects',
      'size': 22.0,
      'route': AppRoutes.project,
    },

    {
      'icons': AssetIcon.volunteerExperience,
      'title': 'Volunteering Experience',
      'size': 22.0,
      'route': AppRoutes.volunteeringExper,
    },
    {
      'icons': AssetIcon.education,
      'title': 'Professional Exams',
      'size': 22.0,
      'route': AppRoutes.professionalExams,
    },
    {
      'icons': AssetIcon.star,
      'title': 'Awards & Achievements',
      'size': 22.0,
      'route': AppRoutes.awardsAchievements,
    },
    {
      'icons': AssetIcon.seminarsTraining,
      'title': 'Seminar & Training',
      'size': 22.0,
      'route': AppRoutes.seminarsTrainings,
    },
    {
      'icons': AssetIcon.organizationsActivities,
      'title': 'Organizations Activities',
      'size': 22.0,
      'route': AppRoutes.organizationActivities,
    },
    {
      'icons': AssetIcon.education,
      'title': 'Languages',
      'size': 22.0,
      'route': AppRoutes.languages,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'Skills',
      'size': 22.0,
      'route': AppRoutes.skill,
    },
    {
      'icons': AssetIcon.affiliations,
      'title': 'Affiliations',
      'size': 22.0,
      'route': AppRoutes.affiliations,
    },
    {
      'icons': AssetIcon.references,
      'title': 'References',
      'size': 22.0,
      'route': AppRoutes.references,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'CV / Resume',
      'size': 22.0,
      'route': AppRoutes.cvAndResume,
    },
  ];

  final _authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark),
      body: Obx(() {
        final profile = _authController.profileData.value;
        if (profile == null) {
          return Center(
            child: CircularProgressIndicator(color: _Tok.accent(isDark)),
          );
        }

        final String fullName = '${profile.firstName} ${profile.lastName}'
            .trim();
        final bool hasPosition =
            profile.position != null && profile.position!.trim().isNotEmpty;
        final ImageProvider? avatar = _getAvatarImage(profile.photoUrl);
        final bool hasAvatar = avatar != null;
        final String initial = fullName.isNotEmpty
            ? fullName[0].toUpperCase()
            : '?';

        return SafeArea(
          child: Column(
            children: [
              // ── Top bar ───────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 8, 0),
                child: Row(
                  children: [
                    Text(
                      'Profile',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: _Tok.ink(isDark),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const Spacer(),
                    _IconBtn(
                      icon: Icons.settings_outlined,
                      onTap: () => Get.toNamed(AppRoutes.setting),
                      isDark: isDark,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ── Scrollable body ───────────────────────────
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  itemCount: _profileData.length + 2,
                  itemBuilder: (context, index) {
                    // HEADER
                    if (index == 0) {
                      return _ProfileHeader(
                        fullName: fullName,
                        initial: initial,
                        hasAvatar: hasAvatar,
                        avatar: avatar,
                        hasPosition: hasPosition,
                        position: profile.position,
                        onEditTap: _navigateToEditProfile,
                        isDark: isDark,
                      );
                    }

                    // FOOTER
                    if (index == _profileData.length + 1) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 12),
                        child: GestureDetector(
                          onTap: () {},
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: _Tok.accent(isDark).withOpacity(0.07),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: _Tok.accent(isDark).withOpacity(0.2),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_circle_outline_rounded,
                                  size: 18,
                                  color: _Tok.accent(isDark),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Add Custom Section',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: _Tok.accent(isDark),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    // LIST ITEMS
                    final item = _profileData[index - 1];
                    return _ProfileItem(
                      iconPath: item['icons'] as String,
                      iconSize: item['size'] as double,
                      title: item['title'] as String,
                      route: item['route'] as String,
                      isDark: isDark,
                      iconBuilder: (path, size) =>
                          _buildAssetIcon(path, size, isDark),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

// ─── Profile Header Card ──────────────────────────────────────
class _ProfileHeader extends StatelessWidget {
  final String fullName;
  final String initial;
  final bool hasAvatar;
  final ImageProvider? avatar;
  final bool hasPosition;
  final String? position;
  final VoidCallback onEditTap;
  final bool isDark;

  const _ProfileHeader({
    required this.fullName,
    required this.initial,
    required this.hasAvatar,
    required this.avatar,
    required this.hasPosition,
    required this.position,
    required this.onEditTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final accent = _Tok.accent(isDark);
    final accentLt = _Tok.accentLt(isDark);
    final ink = _Tok.ink(isDark);
    final muted = _Tok.muted(isDark);
    final surface = _Tok.surface(isDark);
    final avatarBg = _Tok.avatarBg(isDark);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(22),
        border: isDark
            ? Border.all(color: _Tok.border(isDark), width: 0.75)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.35 : 0.055),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Avatar ──────────────────────────────────
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Glow ring
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [accent, accentLt],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withOpacity(isDark ? 0.35 : 0.28),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                  ),
                  // Inner circle
                  Positioned(
                    top: 3,
                    left: 3,
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: avatarBg,
                        image: hasAvatar
                            ? DecorationImage(image: avatar!, fit: BoxFit.cover)
                            : null,
                      ),
                      child: !hasAvatar
                          ? Center(
                              child: Text(
                                initial,
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w800,
                                  color: accent,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            )
                          : null,
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 16),

              // ── Name + Position ──────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      fullName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: ink,
                        letterSpacing: -0.4,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Position — filled
                    if (hasPosition)
                      Row(
                        children: [
                          Icon(
                            Icons.work_outline_rounded,
                            size: 13,
                            color: muted,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              position!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                color: muted,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),

                    // Position — empty
                    if (!hasPosition)
                      GestureDetector(
                        onTap: onEditTap,
                        child: Container(
                          margin: const EdgeInsets.only(top: 2),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _Tok.warnBg(isDark),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: _Tok.warnBorder(isDark)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                size: 12,
                                color: _Tok.warnIcon(isDark),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'No position added — tap to fill',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: _Tok.warnText(isDark),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // ── Edit button ──────────────────────────────
              _IconBtn(
                icon: Icons.edit_rounded,
                onTap: onEditTap,
                size: 38,
                isDark: isDark,
              ),
            ],
          ),

          // ── Completion nudge ──────────────────────────────
          if (!hasPosition) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: isDark ? _Tok.nudgeBg(isDark) : accent.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _Tok.nudgeBorder(isDark)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.tips_and_updates_rounded,
                    size: 16,
                    color: _Tok.nudgeText(isDark),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Complete your profile to stand out to employers.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: _Tok.nudgeText(isDark),
                        height: 1.4,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: onEditTap,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Fill in',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Profile List Item ────────────────────────────────────────
class _ProfileItem extends StatelessWidget {
  final String iconPath;
  final double iconSize;
  final String title;
  final String route;
  final bool isDark;
  final Widget Function(String, double) iconBuilder;

  const _ProfileItem({
    required this.iconPath,
    required this.iconSize,
    required this.title,
    required this.route,
    required this.isDark,
    required this.iconBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final accent = _Tok.accent(isDark);
    final ink = _Tok.ink(isDark);
    final surface = _Tok.surface(isDark);
    final border = _Tok.border(isDark);

    return GestureDetector(
      onTap: () => Navigator.of(context, rootNavigator: true).pushNamed(route),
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
            // Icon pill
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accent.withOpacity(isDark ? 0.14 : 0.08),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Center(child: iconBuilder(iconPath, iconSize)),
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

            // Add button
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: accent.withOpacity(isDark ? 0.14 : 0.08),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(Icons.add_rounded, size: 18, color: accent),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Shared Icon Button ───────────────────────────────────────
class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final bool isDark;

  const _IconBtn({
    required this.icon,
    required this.onTap,
    required this.isDark,
    this.size = 42,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: _Tok.surfaceEl(isDark),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _Tok.border(isDark), width: 0.75),
        ),
        child: Icon(icon, size: 18, color: _Tok.accent(isDark)),
      ),
    );
  }
}
