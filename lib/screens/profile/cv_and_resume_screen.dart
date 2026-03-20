import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/controllers/cv_controller.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class CvAndResumeScreen extends StatelessWidget {
  const CvAndResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cvCtrl = Get.put(CvController());

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final backIcon = isDark ? const Color(0xFFEDF0FF) : Colors.black87;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: appBarBg,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: backIcon),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'cv_screen_title'.tr, // ✅ Localized
          style: TextStyle(
            color: titleColor,
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(
            height: 0.5,
            color: isDark ? const Color(0xFF1E2130) : const Color(0xFFEBEDF5),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFileUpload(cvCtrl, isDark),
            const SizedBox(height: 15),
            Obx(() {
              if (cvCtrl.selectedFile.value != null) {
                return _buildSelectedFile(cvCtrl, isDark);
              } else if (cvCtrl.savedCvPath.value.isNotEmpty) {
                return _buildSavedFile(cvCtrl, isDark);
              }
              return const SizedBox.shrink();
            }),
            const Spacer(),
            _buildButton(cvCtrl, isDark),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildFileUpload(CvController cvCtrl, bool isDark) {
    final labelColor = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final scanningBg = isDark
        ? const Color(0xFF1A2540)
        : Colors.blue.withOpacity(0.1);
    final scanningText = isDark ? const Color(0xFF8AABFF) : Colors.blue;
    final uploadBg = isDark ? const Color(0xFF16181E) : Colors.grey[100]!;
    final uploadBorder = isDark
        ? const Color(0xFF252836)
        : Colors.grey.shade300;
    final uploadIcon = isDark ? const Color(0xFF6B94FF) : Colors.blue;
    final uploadText = isDark ? const Color(0xFF8B93B0) : Colors.grey;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'upload_cv_label'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: labelColor,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 10),
        Obx(() {
          if (cvCtrl.isScanning.value) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: scanningBg,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  CircularProgressIndicator(color: scanningText),
                  const SizedBox(height: 16),
                  Text(
                    'ai_scanning'.tr, // ✅ Localized
                    style: TextStyle(color: scanningText, height: 1.4),
                  ),
                ],
              ),
            );
          }

          return GestureDetector(
            onTap: () => cvCtrl.pickCv(),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: uploadBg,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: uploadBorder),
              ),
              child: Column(
                children: [
                  Icon(Icons.upload_file, size: 40, color: uploadIcon),
                  const SizedBox(height: 10),
                  Text(
                    'browse_file'.tr, // ✅ Localized
                    style: TextStyle(
                      fontSize: 14,
                      color: uploadText,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSelectedFile(CvController cvCtrl, bool isDark) {
    final file = cvCtrl.selectedFile.value!;
    final cardBg = isDark ? const Color(0xFF1C1F2A) : const Color(0xFFF3EFEF);
    final nameColor = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final sizeColor = isDark ? const Color(0xFF8B93B0) : Colors.grey;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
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
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: nameColor,
                    height: 1.2,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "${(file.size / 1024).toStringAsFixed(0)} KB",
                  style: TextStyle(fontSize: 12, color: sizeColor),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => cvCtrl.removeSelectedFile(),
            child: const Icon(Icons.close, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedFile(CvController cvCtrl, bool isDark) {
    final cardBg = isDark
        ? const Color(0xFF0E1535)
        : Colors.blue.withOpacity(0.1);
    final cardBorder = isDark
        ? const Color(0xFF6B94FF).withOpacity(0.25)
        : Colors.blue.withOpacity(0.3);
    final nameColor = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final savedLabel = isDark ? const Color(0xFF8AABFF) : Colors.blue;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cardBorder),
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
                    color: nameColor,
                    height: 1.2,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "saved_cv_tag".tr, // ✅ Localized
                  style: TextStyle(
                    fontSize: 12,
                    color: savedLabel,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: Colors.redAccent,
            ),
            onPressed: () => _showDeleteConfirmDialog(cvCtrl, isDark),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(CvController cvCtrl, bool isDark) {
    Get.defaultDialog(
      backgroundColor: isDark ? const Color(0xFF16181E) : Colors.white,
      title: "delete_cv_title".tr, // ✅ Localized
      titleStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: isDark ? const Color(0xFFEDF0FF) : Colors.black87,
        height: 1.3,
      ),
      middleText: "delete_cv_msg".tr, // ✅ Localized
      middleTextStyle: TextStyle(
        color: isDark ? const Color(0xFF8B93B0) : Colors.black54,
        height: 1.4,
      ),
      textConfirm: "confirm_delete".tr,
      textCancel: "cancel".tr,
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      cancelTextColor: isDark ? const Color(0xFFEDF0FF) : Colors.black87,
      radius: 12,
      onConfirm: () {
        cvCtrl.deleteSavedCv();
        Get.back();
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

  Widget _buildButton(CvController cvCtrl, bool isDark) {
    return Obx(() {
      final isScanning = cvCtrl.isScanning.value;
      final hasFile = cvCtrl.selectedFile.value != null;

      return SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isScanning
                ? (isDark ? const Color(0xFF252836) : Colors.grey.shade400)
                : AppColors.primaryColor,
            foregroundColor: Colors.white,
            elevation: isScanning ? 0 : 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),
          onPressed: isScanning
              ? null
              : () {
                  if (!hasFile) {
                    Get.snackbar(
                      "no_file_err_title".tr,
                      "no_file_err_msg".tr,
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                    );
                  } else {
                    cvCtrl.saveCv();
                  }
                },
          child: isScanning
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "scanning_btn".tr, // ✅ Localized
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        height: 1.4,
                      ),
                    ),
                  ],
                )
              : Text(
                  "save_btn".tr, // ✅ Localized
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
        ),
      );
    });
  }
}
