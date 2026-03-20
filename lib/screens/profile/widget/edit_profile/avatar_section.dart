import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';

class AvatarSection extends StatelessWidget {
  final EditProfileController controller;
  const AvatarSection({super.key, required this.controller});

  static const Color _accent = Color(0xFF2E5BFF);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final avatarBg = isDark ? const Color(0xFF1C1F2A) : const Color(0xFFEEEEEE);
    final iconColor = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFBBBBBB);
    final camBorder = isDark ? const Color(0xFF0F1014) : Colors.white;

    return Center(
      child: Stack(
        children: [
          Obx(() {
            final file = controller.pickedFile.value;
            return Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: avatarBg,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.35 : 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
                image: file != null
                    ? DecorationImage(
                        image: kIsWeb
                            ? NetworkImage(file.path) as ImageProvider
                            : FileImage(File(file.path)),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: file == null
                  ? Icon(Icons.person_rounded, size: 52, color: iconColor)
                  : null,
            );
          }),

          // Camera button
          Positioned(
            bottom: 2,
            right: 2,
            child: GestureDetector(
              onTap: controller.pickImage,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: _accent,
                  shape: BoxShape.circle,
                  border: Border.all(color: camBorder, width: 2.5),
                  boxShadow: [
                    BoxShadow(
                      color: _accent.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
