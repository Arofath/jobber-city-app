import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/constants/pref_keys.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChooseJobScreen extends StatefulWidget {
  const ChooseJobScreen({super.key});

  @override
  State<ChooseJobScreen> createState() => _ChooseJobScreenState();
}

class _ChooseJobScreenState extends State<ChooseJobScreen> {
  String? selectedJobId;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ── Adaptive tokens ───────────────────────────────────
    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final subColor = isDark ? const Color(0xFF8B93B0) : Colors.black54;
    final dividerCol = isDark
        ? const Color(0xFF1E2130)
        : const Color(0xFFF1F0F0);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: appBarBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              AssetIcon.logo,
              width: double.infinity,
              height: 160,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            Text(
              'choose_job_title'.tr, // ✅ Localized
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: titleColor,
                height: 1.3, // Typography fix
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Text(
              'choose_job_subtitle'.tr, // ✅ Localized
              style: TextStyle(
                fontSize: 16,
                color: subColor,
                height: 1.4, // Typography fix
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Divider(color: dividerCol, thickness: 1.4),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _buildJobTypeItem(
                    id: 'seeker',
                    icon: AssetIcon.employer,
                    title: 'role_seeker_title'.tr, // ✅ Localized
                    description: 'role_seeker_desc'.tr, // ✅ Localized
                    backgroundColor: isDark
                        ? const Color(0xFF0E1E4A)
                        : const Color(0xFFEEF3FF),
                    iconColor: const Color(0xFF3476FE),
                    isDark: isDark,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildJobTypeItem(
                    id: 'recruiter',
                    icon: AssetIcon.employee,
                    title: 'role_recruiter_title'.tr, // ✅ Localized
                    description: 'role_recruiter_desc'.tr, // ✅ Localized
                    backgroundColor: isDark
                        ? const Color(0xFF2A1D08)
                        : const Color(0xFFFFF7EC),
                    iconColor: const Color(0xFFFEA01D),
                    isDark: isDark,
                  ),
                ),
              ],
            ),
            const Spacer(),
            _buildButton(isDark),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildJobTypeItem({
    required String id,
    required String icon,
    required String title,
    required String description,
    required Color backgroundColor,
    required Color iconColor,
    required bool isDark,
  }) {
    final isSelected = selectedJobId == id;
    final cardBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final idleBorder = isDark
        ? const Color(0xFF252836)
        : const Color(0xFFF1F0F0);
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final descColor = isDark ? const Color(0xFF8B93B0) : Colors.black45;

    return GestureDetector(
      onTap: () => setState(() => selectedJobId = id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 260,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          border: Border.all(
            color: isSelected ? iconColor : idleBorder,
            width: isSelected ? 3 : 2,
          ),
          borderRadius: BorderRadius.circular(35),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: iconColor.withOpacity(isDark ? 0.15 : 0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: backgroundColor,
              radius: 35,
              child: Image.asset(icon, width: 30, height: 30, color: iconColor),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                height: 1.3, // Typography fix
                color: titleColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: descColor,
                height: 1.4,
              ), // Typography fix
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(bool isDark) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF246BFD),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: isDark ? 2 : 5,
          shadowColor: const Color(0xFF246BFD).withOpacity(0.4),
        ),
        onPressed: () async {
          if (selectedJobId == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'role_select_err_msg'.tr, // ✅ Localized
                  style: const TextStyle(height: 1.4),
                ),
                backgroundColor: Colors.orange,
              ),
            );
            return;
          }

          final prefs = await SharedPreferences.getInstance();
          String? currentUid = prefs.getString(PrefKeys.sessionId);

          if (currentUid != null) {
            await prefs.setString('${currentUid}_job_type', selectedJobId!);

            if (selectedJobId == 'seeker') {
              Get.toNamed(AppRoutes.CityBlankScreen);
            } else if (selectedJobId == 'recruiter') {
              await prefs.setBool('${currentUid}_isSetupComplete', true);
              Get.offAllNamed(AppRoutes.employerMainScreen);
            }
          }
        },
        child: Text(
          'continue_btn'.tr, // ✅ Localized
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            height: 1.4, // Typography fix
          ),
        ),
      ),
    );
  }
}
