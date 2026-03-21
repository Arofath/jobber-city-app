import 'dart:io';

import 'package:flutter/material.dart'; // Update
import 'package:get/get.dart';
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
    if (path == null || path.trim().isEmpty) {
      return null; // គ្មានរូបភាព
    }
    if (path.startsWith('http') || path.startsWith('https')) {
      return NetworkImage(path); // ជារូបភាពពី Google ឬ Internet
    } else {
      return FileImage(File(path)); // ជារូបភាពដែលរើសចេញពី Gallery ទូរស័ព្ទ
    }
  }

  final List<Map<String, dynamic>> profileData = [
    {
      'icons': AssetIcon.profileFilled,
      'title': 'Contact Information',
      'size': 26.0,
      'route': AppRoutes.editContactInfo,
    },
    {
      'icons': AssetIcon.summary,
      'title': 'Summary',
      'size': 26.0,
      'route': AppRoutes.summary,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'Expected Salary',
      'size': 26.0,
      'route': AppRoutes.exectedSalary,
    },
    {
      'icons': AssetIcon.employer,
      'title': 'Work Experience',
      'size': 26.0,
      'route': AppRoutes.workExperience,
    },
    {
      'icons': AssetIcon.education,
      'title': 'Education',
      'size': 26.0,
      'route': AppRoutes.education,
    },
    {
      'icons': AssetIcon.projects,
      'title': 'Projects',
      'size': 24.0,
      'route': AppRoutes.project,
    },
    {
      'icons': AssetIcon.certificationsAndLicenses,
      'title': 'Certifications and Licenses',
      'size': 27.0,
      'route': AppRoutes.certifiAndLicen,
    },
    {
      'icons': AssetIcon.volunteerExperience,
      'title': 'Volunteering Experience',
      'size': 26.0,
      'route': AppRoutes.volunteeringExper,
    },
    {
      'icons': AssetIcon.education,
      'title': 'Professional Exams',
      'size': 26.0,
      'route': AppRoutes.professionalExams,
    },
    {
      'icons': AssetIcon.star,
      'title': 'Awards & Achievements',
      'size': 26.0,
      'route': AppRoutes.awardsAchievements,
    },
    {
      'icons': AssetIcon.seminarsTraining,
      'title': 'Seminar & Training',
      'size': 27.0,
      'route': AppRoutes.seminarsTrainings,
    },
    {
      'icons': AssetIcon.organizationsActivities,
      'title': 'Organizations Activities',
      'size': 26.0,
      'route': AppRoutes.organizationActivities,
    },
    {
      'icons': AssetIcon.education,
      'title': 'Languages',
      'size': 26.0,
      'route': AppRoutes.languages,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'Skills',
      'size': 26.0,
      'route': AppRoutes.skill,
    },
    {
      'icons': AssetIcon.affiliations,
      'title': 'Affilications',
      'size': 26.0,
      'route': AppRoutes.affiliations,
    },
    {
      'icons': AssetIcon.references,
      'title': 'References',
      'size': 20.0,
      'route': AppRoutes.references,
    },
    {
      'icons': AssetIcon.expectedSalary,
      'title': 'CV/Resume',
      'size': 26.0,
      'route': AppRoutes.cvAndResume,
    },
  ];

  /// ✅ SAFE ICON BUILDER (APK FRIENDLY)
  Widget buildAssetIcon(String path, double size) {
    return Image(
      image: AssetImage(path),
      width: size,
      height: size,
      color: Colors.blueAccent,
      errorBuilder: (context, error, stackTrace) {
        return Icon(
          Icons.image_not_supported_outlined,
          size: size,
          color: Colors.blueAccent,
        );
      },
    );
  }

  final _authController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.setting);
            },
            icon: const Icon(Icons.settings_outlined, size: 28),
          ),
        ],
      ),
      body: Obx(() {
        final profile = _authController.profileData.value;

        // បង្ហាញ Loading បើមិនទាន់មានទិន្នន័យ
        if (profile == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                const SizedBox(height: 10),

                /// PROFILE HEADER
                Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey[100],
                      // ប្រើអនុគមន៍ខាងលើដើម្បីផ្តល់ ImageProvider
                      backgroundImage: _getAvatarImage(profile.photoUrl),

                      // បង្ហាញ Icon ពណ៌ប្រផេះ លុះត្រាតែគ្មានរូបភាពសោះតែប៉ុណ្ណោះ
                      child:
                          (profile.photoUrl == null ||
                              profile.photoUrl!.trim().isEmpty)
                          ? Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.grey[400],
                            )
                          : null,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${profile.firstName} ${profile.lastName}',
                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            profile.position ?? '',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _navigateToEditProfile,
                      icon: const Icon(Icons.edit, color: Colors.blueAccent),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                Divider(color: Colors.grey[200], thickness: 1.5),

                /// LIST
                Expanded(
                  child: ListView.builder(
                    itemCount: profileData.length + 1,
                    itemBuilder: (context, index) {
                      if (index == profileData.length) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Center(
                            child: Text(
                              'Add Custom Section',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.blueAccent,
                              ),
                            ),
                          ),
                        );
                      }

                      final item = profileData[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: Row(
                          children: [
                            buildAssetIcon(item['icons'], item['size']),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                item['title'],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(item['route']);
                              },
                              icon: const Icon(
                                Icons.add,
                                color: Colors.blueAccent,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
