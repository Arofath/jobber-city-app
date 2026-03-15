import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
  // Use a simple ID or key for selection to avoid issues with newlines in text
  String? selectedJobId;

  // Save job type data to file
  Future<void> _saveJobTypeData() async {
    try {
      final jobTypeData = {
        'job_type': selectedJobId,
        'saved_at': DateTime.now().toIso8601String(),
      };

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_job_type', jsonEncode(jobTypeData));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Job type saved successfully!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 1),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving data: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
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
            SizedBox(height: 20),
            const Text(
              'Choose Your Job Type',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Text(
              'Choose whether you are looking for a job or you are an organization that needs employees',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Divider(color: Color(0xFFF1F0F0), thickness: 1.4),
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
                    backgroundColor: const Color(0XFFEEF3FF),
                    iconColor: const Color(0XFF3476FE),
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
                    backgroundColor: const Color(0XFFFFF7EC),
                    iconColor: const Color(0XFFFEA01D),
                  ),
                ),
              ],
            ),
            const Spacer(),
            _buildButton(),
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
          color: Colors.white,
          border: Border.all(
            color: isSelected ? iconColor : const Color(0xFFF1F0F0),
            width: isSelected ? 3 : 2,
          ),
          borderRadius: BorderRadius.circular(35),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: iconColor.withOpacity(0.1),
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
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.black45),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // choose_job_screen.dart (កន្លែង _buildButton)

  Widget _buildButton() {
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
          elevation: 5,
        ),
        onPressed: () async {
          if (selectedJobId == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Please select a role to continue'),
                backgroundColor: Colors.orange,
              ),
            );
            return;
          }

          final prefs = await SharedPreferences.getInstance();

          // 🌟 ១. ទាញយក UID របស់គណនីដែលទើបតែ Login/Register
          String? currentUid = prefs.getString(PrefKeys.sessionId);

          if (currentUid != null) {
            // 🌟 ២. រក្សាទុកជម្រើសនេះដោយភ្ជាប់ជាមួយ UID របស់គណនីនោះ
            await prefs.setString('${currentUid}_job_type', selectedJobId!);

            // ៣. តម្រង់ទិស
            if (selectedJobId == 'seeker') {
              Get.toNamed(AppRoutes.CityBlankScreen);
            } else if (selectedJobId == 'recruiter') {
              // ពេលរើស Recruiter អាចចាត់ទុកថា Setup រួចរាល់តែម្ដងក៏បាន
              await prefs.setBool('${currentUid}_isSetupComplete', true);
              Get.offAllNamed(AppRoutes.employerMainScreen);
            }
          }
        },
        child: const Text(
          "Continue",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
