import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart'; // Update
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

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

  String get _fullName {
    final parts = <String>[];
    if (_firstName.isNotEmpty) parts.add(_firstName);
    if (_middleName.isNotEmpty) parts.add(_middleName);
    if (_lastName.isNotEmpty) parts.add(_lastName);
    return parts.isNotEmpty ? parts.join(' ') : 'Your Name';
  }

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
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _authController.logout();
            },
            icon: const Icon(Icons.logout, size: 28),
          ),
        ],
      ),
      body: Obx(() {
        final profile = _authController.profileData.value;
        final auth = _authController.authData.value;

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
                      backgroundImage:
                          (profile.photoUrl != null &&
                              profile.photoUrl!.isNotEmpty)
                          ? (kIsWeb
                                ? NetworkImage(profile.photoUrl!)
                                : FileImage(File(profile.photoUrl!))
                                      as ImageProvider)
                          : null,
                      child: _avatarPath == null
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
                            _position ?? '',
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
