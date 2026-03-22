import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/cv_controller.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color surfaceEl(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF7F8FC);
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFEBEDF5);
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF0F0F0F);
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF4A4A4A);
  static Color muted(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFF8A8A8A);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  // ពណ៌ស្រាលសម្រាប់ Background (ឧ. ផ្ទៃពណ៌ខៀវព្រាលៗ)
  static Color accentBg(bool d) => d
      ? const Color(0xFF2E5BFF).withOpacity(0.15)
      : Colors.blue.withOpacity(0.1);
}

class CvAndResumeScreen extends StatelessWidget {
  const CvAndResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ១. ហៅ Controller មកប្រើ
    final cvCtrl = Get.put(CvController());
    // 🌟 ឆែក Theme
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: _Tok.scaffoldBg(isDark),
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _Tok.ink(isDark)),
          onPressed: () => Get.back(), // ប្រើ Get.back() ជំនួស Navigator
        ),
        title: Text(
          'CV/Resume',
          style: TextStyle(
            color: _Tok.ink(isDark),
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
            _buildFileUpload(cvCtrl, isDark), // បញ្ជូន isDark ទៅ Widget

            const SizedBox(height: 15),

            // ២. ប្រើ Obx ដើម្បីបង្ហាញ File ពេលមានការ Update
            Obx(() {
              if (cvCtrl.selectedFile.value != null) {
                return _buildSelectedFile(cvCtrl, isDark);
              } else if (cvCtrl.savedCvPath.value.isNotEmpty) {
                // ករណីធ្លាប់ Save ពីមុនមក
                return _buildSavedFile(cvCtrl, isDark);
              }
              return const SizedBox.shrink();
            }),

            const Spacer(),
            _buildButton(cvCtrl, isDark), // បញ្ជូន isDark ទៅប៊ូតុង Save
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ── កន្លែង Upload ──
  Widget _buildFileUpload(CvController cvCtrl, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload CV/Resume',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: _Tok.ink(isDark),
          ),
        ),
        const SizedBox(height: 10),
        Obx(() {
          // បង្ហាញ Loading ពេល AI កំពុង Scan
          if (cvCtrl.isScanning.value) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: _Tok.accentBg(isDark),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  CircularProgressIndicator(color: _Tok.accent(isDark)),
                  const SizedBox(height: 16),
                  Text(
                    'AI is scanning your CV...',
                    style: TextStyle(color: _Tok.accent(isDark)),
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
                color: _Tok.surfaceEl(isDark),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _Tok.border(isDark)),
              ),
              child: Column(
                children: [
                  Icon(Icons.upload_file, size: 40, color: _Tok.accent(isDark)),
                  const SizedBox(height: 10),
                  Text(
                    'Browse File',
                    style: TextStyle(fontSize: 14, color: _Tok.muted(isDark)),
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
  Widget _buildSelectedFile(CvController cvCtrl, bool isDark) {
    final file = cvCtrl.selectedFile.value!;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _Tok.surfaceEl(isDark),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _Tok.border(isDark)),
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
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: _Tok.ink(isDark),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "${(file.size / 1024).toStringAsFixed(0)} KB",
                  style: TextStyle(fontSize: 12, color: _Tok.muted(isDark)),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => cvCtrl.removeSelectedFile(), // លុប File ចោលវិញ
            child: const Icon(Icons.close, color: Colors.redAccent),
          ),
        ],
      ),
    );
  }

  // ── បង្ហាញ File ដែលធ្លាប់ Save ពីមុន ──
  Widget _buildSavedFile(CvController cvCtrl, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _Tok.accentBg(isDark),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _Tok.accent(isDark).withOpacity(0.3)),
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
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: _Tok.ink(isDark),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "Saved CV",
                  style: TextStyle(fontSize: 12, color: _Tok.accent(isDark)),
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
              _showDeleteConfirmDialog(cvCtrl, isDark);
            },
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(CvController cvCtrl, bool isDark) {
    Get.defaultDialog(
      backgroundColor: _Tok.surface(isDark),
      title: "Delete CV",
      titleStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: _Tok.ink(isDark),
      ),
      middleText: "Are you sure you want to delete your saved CV?",
      middleTextStyle: TextStyle(color: _Tok.sub(isDark)),
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      cancelTextColor: _Tok.ink(isDark),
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
        color: Colors.redAccent.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(
        Icons.picture_as_pdf,
        color: Colors.redAccent,
        size: 24,
      ),
    );
  }

  // ── ប៊ូតុង Save ──
  Widget _buildButton(CvController cvCtrl, bool isDark) {
    return Obx(() {
      bool isScanning = cvCtrl.isScanning.value;
      bool hasFile = cvCtrl.selectedFile.value != null;
      return SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isScanning
                ? _Tok.border(isDark)
                : _Tok.accent(isDark),
            foregroundColor: Colors.white,
            elevation: isScanning ? 0 : 8,
            shadowColor: _Tok.accent(isDark).withOpacity(0.3),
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
                    const SizedBox(width: 10),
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
