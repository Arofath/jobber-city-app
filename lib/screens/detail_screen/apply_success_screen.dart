import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class ApplySuccessScreen extends StatelessWidget {
  const ApplySuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែកមើល Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    final titleColor = isDark ? Colors.white : Colors.black87;
    final subTitleColor = isDark ? Colors.grey[400] : Colors.grey[600];

    return Scaffold(
      backgroundColor: bgColor, // 🌟 ប្តូរពណ៌តាម Theme
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // រូបតំណាងជោគជ័យ
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_rounded,
                    color: Colors.green,
                    size: 100, // បង្កើនទំហំបន្តិចឱ្យមើលទៅស្អាត
                  ),
                ),
                const SizedBox(height: 32),

                // អក្សរអបអរសាទរ
                Text(
                  "Application Sent!",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: titleColor, // 🌟 ពណ៌តាម Theme
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Your resume has been successfully sent to the employer. Good luck!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: subTitleColor, // 🌟 ពណ៌តាម Theme
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 48),

                // ប៊ូតុងត្រឡប់ទៅ Home
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // 🌟 ប្រើ offAllNamed ដើម្បីលុប History នៃទំព័រមុនៗចោលទាំងអស់
                      Get.offAllNamed(AppRoutes.MainScreen);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Back to Home",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
