import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/cv_controller.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class CvAndResumeScreen extends StatelessWidget {
  const CvAndResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ១. ហៅ Controller មកប្រើ
    final cvCtrl = Get.put(CvController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Get.back(), // ប្រើ Get.back() ជំនួស Navigator
        ),
        title: const Text(
          'CV/Resume',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFileUpload(cvCtrl), // បញ្ជូន Controller ទៅ Widget

            const SizedBox(height: 15),

            // ២. ប្រើ Obx ដើម្បីបង្ហាញ File ពេលមានការ Update
            Obx(() {
              if (cvCtrl.selectedFile.value != null) {
                return _buildSelectedFile(cvCtrl);
              } else if (cvCtrl.savedCvPath.value.isNotEmpty) {
                // ករណីធ្លាប់ Save ពីមុនមក
                return _buildSavedFile(cvCtrl);
              }
              return const SizedBox.shrink();
            }),

            const Spacer(),
            _buildButton(cvCtrl), // បញ្ជូន Controller ទៅប៊ូតុង Save
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ── កន្លែង Upload ──
  Widget _buildFileUpload(CvController cvCtrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Upload CV/Resume',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Obx(() {
          // បង្ហាញ Loading ពេល AI កំពុង Scan (បើអ្នកដាក់មុខងារ Gemini)
          if (cvCtrl.isScanning.value) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(
                    'AI is scanning your CV...',
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            );
          }

          // ប៊ូតុងចុចរើស File ធម្មតា
          return GestureDetector(
            onTap: () => cvCtrl.pickCv(), // ហៅមុខងារពី Controller
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Column(
                children: [
                  Icon(Icons.upload_file, size: 40, color: Colors.blue),
                  SizedBox(height: 10),
                  Text(
                    'Browse File',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  // ── ពេលកំពុងរើស File ថ្មី (មិនទាន់ Save) ──
  Widget _buildSelectedFile(CvController cvCtrl) {
    final file = cvCtrl.selectedFile.value!;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 243, 239, 239),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _pdfIcon(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "${(file.size / 1024).toStringAsFixed(0)} KB",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => cvCtrl.removeSelectedFile(), // លុប File ចោលវិញ
            child: const Icon(Icons.close, color: Colors.red),
          ),
        ],
      ),
    );
  }

  // ── បង្ហាញ File ដែលធ្លាប់ Save ពីមុន ──
  Widget _buildSavedFile(CvController cvCtrl) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          _pdfIcon(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cvCtrl.savedCvName.value,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                const Text(
                  "Saved CV",
                  style: TextStyle(fontSize: 12, color: Colors.blue),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: Colors.redAccent,
            ),
            onPressed: () {
              // ហៅផ្ទាំងសួរផ្ទៀងផ្ទាត់ មុននឹងលុប
              _showDeleteConfirmDialog(cvCtrl);
            },
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(CvController cvCtrl) {
    Get.defaultDialog(
      title: "Delete CV",
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      middleText: "Are you sure you want to delete your saved CV?",
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      cancelTextColor: Colors.black87,
      radius: 12,
      onConfirm: () {
        cvCtrl.deleteSavedCv(); // ហៅមុខងារលុបពី Controller
        Get.back(); // បិទ Dialog ក្រោយពេលលុបរួច
      },
    );
  }

  Widget _pdfIcon() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.picture_as_pdf, color: Colors.white, size: 24),
    );
  }

  // ── ប៊ូតុង Save ──
  Widget _buildButton(CvController cvCtrl) {
    return Obx(() {
      bool isScanning = cvCtrl.isScanning.value;
      bool hasFile = cvCtrl.selectedFile.value != null;
      return SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isScanning
                ? Colors.grey.shade400
                : AppColors.primaryColor,
            foregroundColor: Colors.white,
            elevation: isScanning ? 0 : 8,
            shadowColor: Colors.blue.withOpacity(0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),
          onPressed: isScanning
              ? null
              : () {
                  if (!hasFile) {
                    Get.snackbar(
                      "No File Selected",
                      "Please upload your CV first",
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                    );
                  } else {
                    // ហៅមុខងារ Save ទៅក្នុង SharedPreferences
                    cvCtrl.saveCv();
                  }
                },
          child: isScanning
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    ),
                    SizedBox(width: 10),
                    const Text(
                      "Scanning...",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                )
              : const Text(
                  "Save",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
        ),
      );
    });
  }
}
