import 'dart:io';

import 'package:flutter/material.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_type_widget.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class JobCardWidget extends StatelessWidget {
  const JobCardWidget({
    super.key,
    this.width,
    required this.logoUrl,
    required this.jobTitle,
    required this.companyName,
    required this.location,
    required this.salaryMin,
    required this.salaryMax,
    required this.jobType,
    required this.workMode,
    required this.icon,
    this.height,
    this.rightPadding,
    this.onTap,
  });

  final String logoUrl;
  final String jobTitle;
  final String companyName;
  final String location;
  final double salaryMin;
  final double salaryMax;
  final String jobType;
  final String workMode;
  final String icon;
  final double? width;
  final double? height;
  final double? rightPadding;
  final VoidCallback? onTap;

  // ── Logo builder (unchanged) ──────────────────────────────
  Widget _buildLogo(String path) {
    if (path.trim().isEmpty) {
      return const Icon(Icons.business_rounded, color: Colors.grey, size: 24);
    }
    if (path.startsWith('http') || path.startsWith('https')) {
      return Image.network(
        path,
        height: 37,
        width: 37,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.business_rounded, color: Colors.grey),
      );
    }
    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        height: 37,
        width: 37,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.business_rounded, color: Colors.grey),
      );
    }
    return Image.file(
      File(path),
      height: 37,
      width: 37,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          const Icon(Icons.business_rounded, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ── Adaptive tokens ───────────────────────────────────
    final cardBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final cardBorder = isDark ? const Color(0xFF252836) : AppColors.thirdColor;
    final logoBorder = isDark
        ? const Color(0xFF252836)
        : AppColors.textSecondary;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final subColor = isDark ? const Color(0xFF8B93B0) : AppColors.textSecondary;
    final dividerCol = isDark ? const Color(0xFF1E2130) : Colors.grey.shade300;
    final shadowCol = Colors.black.withOpacity(isDark ? 0.28 : 0.0);

    return Container(
      width: width,
      margin: EdgeInsets.only(right: rightPadding ?? 0.0, bottom: 16, top: 5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 0.75),
        boxShadow: [
          BoxShadow(
            color: shadowCol,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row: logo + title + bookmark ──────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo container
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1C1F2A) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 0.75, color: logoBorder),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: _buildLogo(logoUrl),
                ),
              ),

              const SizedBox(width: 12),

              // Job title + company name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      jobTitle,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: titleColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      companyName,
                      style: TextStyle(color: subColor, fontSize: 14),
                    ),
                  ],
                ),
              ),

              // Bookmark / action icon
              GestureDetector(
                onTap: onTap,
                child: Image.asset(
                  icon,
                  height: 24,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),

          // ── Divider ───────────────────────────────────────
          Divider(height: 30, thickness: 0.5, color: dividerCol),

          // ── Location ──────────────────────────────────────
          Text(location, style: TextStyle(color: subColor, fontSize: 14)),

          const SizedBox(height: 8),

          // ── Salary ────────────────────────────────────────
          Text(
            '\$${salaryMin.toInt()} - \$${salaryMax.toInt()} /month',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          // ── Job type tags ─────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              JobTypeWidget(jobType: jobType),
              const SizedBox(width: 8),
              JobTypeWidget(jobType: workMode),
            ],
          ),
        ],
      ),
    );
  }
}
