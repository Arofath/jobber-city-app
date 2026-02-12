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

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: EdgeInsets.only(right: rightPadding ?? 0.0, bottom: 16, top: 5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.thirdColor, width: 0.5),
        // បន្ថែម Shadow តិចៗដើម្បីឱ្យដូចក្នុងរូបភាព
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // តម្រង់ទៅខាងឆ្វេងទាំងអស់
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
                    color: AppColors.textSecondary,
                  ),
                ),
                child: Image.asset(logoUrl, height: 37, width: 37),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      jobTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      companyName,
                      style: TextStyle(
                        color: AppColors.textSecondary,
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
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
          const Divider(height: 30, thickness: 0.5), // បន្ថែម Space ឱ្យ Divider
          // ផ្នែកទីតាំង និងប្រាក់ខែ (ដក Center ចេញ)
          Text(
            location,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${salaryMin.toInt()} - \$${salaryMax.toInt()} /month',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          // ផ្នែក Tags (តម្រង់ទៅខាងឆ្វេងវិញ)
          Row(
            mainAxisAlignment: MainAxisAlignment.start, // កែពី Center មក Start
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

//job.isSaved ? AssetIcon.bookmarkFilled : AssetIcon.bookmark,
