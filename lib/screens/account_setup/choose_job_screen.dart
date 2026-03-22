import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/constants/pref_keys.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFF1F0F0);
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF0F0F0F);
  static Color muted(bool d) => d ? const Color(0xFFAAAAAA) : Colors.black54;
  static Color divider(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF1F0F0);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF246BFD);
}

class ChooseJobScreen extends StatefulWidget {
  const ChooseJobScreen({super.key});

  @override
  State<ChooseJobScreen> createState() => _ChooseJobScreenState();
}

class _ChooseJobScreenState extends State<ChooseJobScreen> {
  // Use a simple ID or key for selection to avoid issues with newlines in text
  String? selectedJobId;

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែកមើល Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark),
      appBar: AppBar(
        backgroundColor: _Tok.scaffoldBg(isDark),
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
              // បើ Logo របស់អ្នកមានពណ៌ខ្មៅ អ្នកអាចប្រើ color: isDark ? Colors.white : null
            ),
            const SizedBox(height: 20),
            Text(
              'Choose Your Job Type',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Text(
              'Choose whether you are looking for a job or you are an organization that needs employees',
              style: TextStyle(
                fontSize: 16,
                color: _Tok.muted(isDark), // 🌟 ពណ៌ Subtitle
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Divider(
              color: _Tok.divider(isDark),
              thickness: 1.4,
            ), // 🌟 ពណ៌ Divider
            const SizedBox(height: 15),
            Row(
              children: [
                // Option 1: Find a Job
                Expanded(
                  child: _buildJobTypeItem(
                    id: 'seeker',
                    icon: AssetIcon.employer,
                    title: 'Find a Job',
                    description: 'I want to find a\n job for me.',
                    // កែប្រែពណ៌ Background Icon អោយងងឹតពេល Dark Mode
                    backgroundColor: isDark
                        ? const Color(0xFF3476FE).withOpacity(0.15)
                        : const Color(0XFFEEF3FF),
                    // កែប្រែពណ៌ Icon អោយភ្លឺបន្តិចពេល Dark Mode
                    iconColor: isDark
                        ? const Color(0xFF6B94FF)
                        : const Color(0XFF3476FE),
                    isDark: isDark,
                  ),
                ),
                const SizedBox(width: 15),
                // Option 2: Find Employee
                Expanded(
                  child: _buildJobTypeItem(
                    id: 'recruiter',
                    icon: AssetIcon.employee,
                    title: 'Find an\nEmployee',
                    description: 'I want to find\nemployees.',
                    // កែប្រែពណ៌ Background Icon អោយងងឹតពេល Dark Mode
                    backgroundColor: isDark
                        ? const Color(0XFFFEA01D).withOpacity(0.15)
                        : const Color(0XFFFFF7EC),
                    // កែប្រែពណ៌ Icon អោយភ្លឺបន្តិចពេល Dark Mode
                    iconColor: isDark
                        ? const Color(0xFFFFB74D)
                        : const Color(0XFFFEA01D),
                    isDark: isDark,
                  ),
                ),
              ],
            ),
            const Spacer(),
            _buildButton(isDark), // 🌟 បញ្ជូន isDark ទៅប៊ូតុង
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
    required bool isDark, // 🌟 ទទួលយក Theme State
  }) {
    final bool isSelected = selectedJobId == id;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedJobId = id;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 260,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _Tok.surface(isDark), // 🌟 ផ្ទៃ Background របស់កាត
          border: Border.all(
            color: isSelected ? iconColor : _Tok.border(isDark), // 🌟 ពណ៌គែម
            width: isSelected ? 2.5 : 1.5,
          ),
          borderRadius: BorderRadius.circular(35),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: iconColor.withOpacity(
                      isDark ? 0.3 : 0.1,
                    ), // ដំឡើងស្រមោលពេល Dark Mode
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
                height: 1.2,
                color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើងកាត
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: _Tok.muted(isDark), // 🌟 ពណ៌ Subtitle កាត
              ),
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
          backgroundColor: _Tok.accent(
            isDark,
          ), // 🌟 ប្រើប្រាស់ Adaptive Color សម្រាប់ប៊ូតុង
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: isDark ? 0 : 5, // បិទស្រមោលពេល Dark Mode អោយស្អាតជាងមុន
        ),
        onPressed: () async {
          if (selectedJobId == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Please select a role to continue'),
                backgroundColor: isDark
                    ? const Color(0xFFEF6C00)
                    : Colors.orange,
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
        child: const Text(
          "Continue",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
