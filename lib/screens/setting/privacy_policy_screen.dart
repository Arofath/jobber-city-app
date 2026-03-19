import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED for .tr

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.iconTheme.color, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'privacy_policy_title'.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20, // Slightly reduced for Khmer title length
            color: theme.textTheme.titleLarge?.color,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _section(context, title: 'sec_1_title'.tr, body: 'sec_1_body'.tr),
              const SizedBox(height: 18),
              _section(context, title: 'sec_2_title'.tr, body: 'sec_2_body'.tr),
              const SizedBox(height: 18),
              _section(context, title: 'sec_3_title'.tr, body: 'sec_3_body'.tr),
              const SizedBox(height: 18),
              _section(context, title: 'sec_4_title'.tr, body: 'sec_4_body'.tr),
              const SizedBox(height: 18),
              _section(context, title: 'sec_5_title'.tr, body: 'sec_5_body'.tr),
              const SizedBox(height: 18),
              _section(context, title: 'sec_6_title'.tr, body: 'sec_6_body'.tr),
              const SizedBox(height: 18),
              _section(context, title: 'sec_7_title'.tr, body: 'sec_7_body'.tr),
              const SizedBox(height: 18),
              _section(context, title: 'sec_8_title'.tr, body: 'sec_8_body'.tr),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(
    BuildContext context, {
    required String title,
    required String body,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1D29) : theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.black.withOpacity(0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: theme.textTheme.bodyLarge?.color,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: TextStyle(
              fontSize: 14,
              height: 1.6, // Increased height for Khmer legibility
              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}
