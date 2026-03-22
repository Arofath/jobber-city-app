import 'dart:io';

import 'package:flutter/material.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_type_widget.dart';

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

  // 🌟 ហុច BuildContext ចូលដើម្បីអាចទាញពណ៌ពី Theme សម្រាប់ Icon
  Widget _buildLogo(BuildContext context, String path) {
    final fallbackIconColor = Theme.of(context).hintColor;

    if (path.trim().isEmpty) {
      return Icon(Icons.business_rounded, color: fallbackIconColor, size: 24);
    }
    if (path.startsWith('http') || path.startsWith('https')) {
      return Image.network(
        path,
        height: 37,
        width: 37,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Icon(Icons.business_rounded, color: fallbackIconColor),
      );
    }
    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        height: 37,
        width: 37,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Icon(Icons.business_rounded, color: fallbackIconColor),
      );
    }
    return Image.file(
      File(path),
      height: 37,
      width: 37,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          Icon(Icons.business_rounded, color: fallbackIconColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 កំណត់អថេរសម្រាប់ឆែកមើល Dark Mode និងពណ៌
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final textColor = Theme.of(context).textTheme.titleLarge?.color;
    final subtitleColor = Theme.of(context).hintColor;
    final dividerColor = Theme.of(context).dividerColor;

    return Container(
      width: width,
      margin: EdgeInsets.only(right: rightPadding ?? 0.0, bottom: 16, top: 5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // 🌟 ដូរពី Colors.white
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : dividerColor.withOpacity(0.5), // 🌟
          width: 0.5,
        ),
        boxShadow: [
          // 🌟 បន្ថែម Shadow តិចៗដើម្បីឱ្យដូចក្នុងរូបភាព និងស៊ីគ្នានឹង Theme
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    width: 0.5,
                    color: isDark ? Colors.white12 : dividerColor, // 🌟
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  // 🌟 ហុច context ទៅឲ្យអនុគមន៍
                  child: _buildLogo(context, logoUrl),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      jobTitle,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: textColor, // 🌟 ដូរពណ៌អក្សរតាម Theme
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      companyName,
                      style: TextStyle(
                        color: subtitleColor, // 🌟
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Image.asset(
                  icon,
                  height: 24,
                  color: isDark
                      ? Colors.blue[300]
                      : primaryColor, // 🌟 ឲ្យភ្លឺបន្តិចពេល Dark Mode
                ),
              ),
            ],
          ),
          Divider(
            height: 30,
            thickness: 0.5,
            color: dividerColor.withOpacity(isDark ? 0.2 : 0.5), // 🌟
          ),
          Text(
            location,
            style: TextStyle(color: subtitleColor, fontSize: 14), // 🌟
          ),
          const SizedBox(height: 8),
          Text(
            '\$${salaryMin.toInt()} - \$${salaryMax.toInt()} /month',
            style: TextStyle(
              color: isDark ? Colors.blue[300] : primaryColor, // 🌟
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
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
