import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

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
  static Color warnBg(bool d) =>
      d ? const Color(0xFF2A1F0A) : const Color(0xFFFFF7E6);
  static Color warnBorder(bool d) => d
      ? const Color(0xFFFFB020).withOpacity(0.25)
      : const Color(0xFFFFB020).withOpacity(0.35);
  static Color warnText(bool d) =>
      d ? const Color(0xFFFFB74D) : const Color(0xFFB45309);
  static Color nudgeBg(bool d) =>
      d ? const Color(0xFF0E1535) : Colors.transparent;
  static Color nudgeBorder(bool d) => d
      ? const Color(0xFF6B94FF).withOpacity(0.22)
      : const Color(0xFF2E5BFF).withOpacity(0.12);
  static Color nudgeText(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF2E5BFF);
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authController = Get.find<AuthController>();

  // ✅ Updated list using Translation Keys instead of raw strings
  final List<Map<String, dynamic>> _profileData = [
    {
      'icons': AssetIcon.profileFilled,
      'title': 'contact_info',
      'size': 22.0,
      'route': AppRoutes.editContactInfo,
    },
    {
      'icons': AssetIcon.summary,
      'title': 'summary',
      'size': 22.0,
      'route': AppRoutes.summary,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'expected_salary',
      'size': 22.0,
      'route': AppRoutes.exectedSalary,
    },
    {
      'icons': AssetIcon.employer,
      'title': 'work_exp',
      'size': 22.0,
      'route': AppRoutes.workExperience,
    },
    {
      'icons': AssetIcon.education,
      'title': 'education',
      'size': 22.0,
      'route': AppRoutes.education,
    },
    {
      'icons': AssetIcon.projects,
      'title': 'projects',
      'size': 22.0,
      'route': AppRoutes.project,
    },
    {
      'icons': AssetIcon.volunteerExperience,
      'title': 'volunteer_exp',
      'size': 22.0,
      'route': AppRoutes.volunteeringExper,
    },
    {
      'icons': AssetIcon.education,
      'title': 'prof_exams',
      'size': 22.0,
      'route': AppRoutes.professionalExams,
    },
    {
      'icons': AssetIcon.star,
      'title': 'awards',
      'size': 22.0,
      'route': AppRoutes.awardsAchievements,
    },
    {
      'icons': AssetIcon.seminarsTraining,
      'title': 'seminar_training',
      'size': 22.0,
      'route': AppRoutes.seminarsTrainings,
    },
    {
      'icons': AssetIcon.organizationsActivities,
      'title': 'org_activities',
      'size': 22.0,
      'route': AppRoutes.organizationActivities,
    },
    {
      'icons': AssetIcon.education,
      'title': 'languages',
      'size': 22.0,
      'route': AppRoutes.languages,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'skills',
      'size': 22.0,
      'route': AppRoutes.skill,
    },

    {
      'icons': AssetIcon.expectedSalary,
      'title': 'cv_resume',
      'size': 22.0,
      'route': AppRoutes.cvAndResume,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark),
      body: Obx(() {
        final profile = _authController.profileData.value;
        if (profile == null)
          return Center(
            child: CircularProgressIndicator(color: _Tok.accent(isDark)),
          );

        final String fullName = '${profile.firstName} ${profile.lastName}'
            .trim();
        final bool hasPosition =
            profile.position != null && profile.position!.trim().isNotEmpty;
        final ImageProvider? avatar = _getAvatarImage(profile.photoUrl);
        final String initial = fullName.isNotEmpty
            ? fullName[0].toUpperCase()
            : '?';

        return SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 8, 0),
                child: Row(
                  children: [
                    Text(
                      'profile_title'.tr,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: _Tok.ink(isDark),
                        height: 1.3,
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
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  itemCount: _profileData.length + 2,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return _ProfileHeader(
                        fullName: fullName,
                        initial: initial,
                        hasAvatar: avatar != null,
                        avatar: avatar,
                        hasPosition: hasPosition,
                        position: profile.position,
                        onEditTap: () => _navigateToEditProfile(profile),
                        isDark: isDark,
                      );
                    }
                    if (index == _profileData.length + 1) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 12),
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
                                'add_custom_section'.tr,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: _Tok.accent(isDark),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    final item = _profileData[index - 1];
                    return _ProfileItem(
                      iconPath: item['icons'],
                      iconSize: item['size'],
                      title: (item['title'] as String).tr, // ✅ Translated
                      route: item['route'],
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

  void _navigateToEditProfile(dynamic profile) async {
    await Navigator.of(context, rootNavigator: true).pushNamed(
      AppRoutes.editProfile,
      arguments: {
        'firstName': profile.firstName,
        'middleName': profile.middleName ?? '',
        'lastName': profile.lastName,
        'position': profile.position,
        'avatarPath': profile.photoUrl,
      },
    );
  }

  ImageProvider? _getAvatarImage(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http')) return NetworkImage(path);
    return FileImage(File(path));
  }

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
}

class _ProfileHeader extends StatelessWidget {
  final String fullName, initial;
  final bool hasAvatar, hasPosition, isDark;
  final ImageProvider? avatar;
  final String? position;
  final VoidCallback onEditTap;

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
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _Tok.surface(isDark),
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
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [accent, _Tok.accentLt(isDark)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 3,
                    left: 3,
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _Tok.avatarBg(isDark),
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
                                ),
                              ),
                            )
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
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
                        color: _Tok.ink(isDark),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (hasPosition)
                      Row(
                        children: [
                          Icon(
                            Icons.work_outline_rounded,
                            size: 13,
                            color: _Tok.muted(isDark),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              position!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                color: _Tok.muted(isDark),
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    if (!hasPosition)
                      GestureDetector(
                        onTap: onEditTap,
                        child: Container(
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
                                color: _Tok.warnText(isDark),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'no_position'.tr,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: _Tok.warnText(isDark),
                                  fontWeight: FontWeight.w500,
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              _IconBtn(
                icon: Icons.edit_rounded,
                onTap: onEditTap,
                size: 38,
                isDark: isDark,
              ),
            ],
          ),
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
                      'complete_nudge'.tr,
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
                      child: Text(
                        'fill_in'.tr,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.3,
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

class _ProfileItem extends StatelessWidget {
  final String iconPath, title, route;
  final double iconSize;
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
    return GestureDetector(
      onTap: () => Navigator.of(context, rootNavigator: true).pushNamed(route),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
          color: _Tok.surface(isDark),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _Tok.border(isDark),
            width: isDark ? 0.75 : 1.0,
          ),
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
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: _Tok.ink(isDark),
                  height: 1.4,
                ),
              ),
            ),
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
