// lib/screens/employer/recruit_screen.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/constants/pref_keys.dart';
import 'package:jobber_city_app/controllers/post_job_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/screens/find_employee_screen/post_job_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RecruitScreen extends StatefulWidget {
  const RecruitScreen({super.key});

  @override
  State<RecruitScreen> createState() => _RecruitScreenState();
}

class _RecruitScreenState extends State<RecruitScreen>
    with SingleTickerProviderStateMixin {
  final PostJobController _jobController = Get.put(PostJobController());
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));
    _loadMyJobs();
  }

  Future<void> _loadMyJobs() async {
    final prefs = await SharedPreferences.getInstance();
    String? currentUid = prefs.getString(PrefKeys.sessionId);
    if (currentUid != null) {
      await _jobController.fetchMyPostedJobs(currentUid);
    }
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _buildAppBar(context),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: Obx(() {
            final myJobs = _jobController.myPostedJobs;

            if (_jobController.isLoading.value && myJobs.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return RefreshIndicator(
              onRefresh: _loadMyJobs,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _OverviewCard(jobs: myJobs.toList()),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Active Job Posts',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(
                              context,
                            ).textTheme.titleLarge?.color,
                            letterSpacing: -0.2,
                          ),
                        ),
                        Text(
                          '${myJobs.length} posts',
                          style: TextStyle(
                            fontSize: 13,
                            color: Theme.of(context).hintColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (myJobs.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(40.0),
                          child: Text(
                            "You haven't posted any jobs yet.",
                            style: TextStyle(
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                        ),
                      )
                    else
                      ...myJobs.map((job) => _JobPostCard(job: job)),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
      floatingActionButton: const _PostJobFAB(),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      title: Text(
        'Recruit',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Theme.of(context).textTheme.titleLarge?.color,
          letterSpacing: -0.4,
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Theme.of(context).dividerColor.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.filter_list_rounded,
            size: 20,
            color: Theme.of(context).iconTheme.color,
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: Theme.of(context).dividerColor.withOpacity(0.1),
        ),
      ),
    );
  }
}

// ── Overview Card (រក្សាពណ៌ Gradient ព្រោះអក្សរពណ៌សស្រាប់) ───────────
class _OverviewCard extends StatelessWidget {
  final List<JobModel> jobs;

  const _OverviewCard({required this.jobs});

  @override
  Widget build(BuildContext context) {
    final int totalJobPosts = jobs.length;
    final int totalVacancies = jobs.fold<int>(
      0,
      (sum, job) => sum + job.vacancy,
    );
    const int totalApplicants = 0;
    final String companyName = jobs.isNotEmpty
        ? jobs.first.companyName
        : 'My Company';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A3A8F), Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E5BFF).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.business_rounded, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                companyName,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withOpacity(0.85),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Recruitment Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _OverviewStat(value: '$totalJobPosts', label: 'Job Posts'),
              const SizedBox(width: 12),
              _OverviewStat(value: '$totalApplicants', label: 'Applicants'),
              const SizedBox(width: 12),
              _OverviewStat(value: '$totalVacancies', label: 'Vacancies'),
            ],
          ),
        ],
      ),
    );
  }
}

class _OverviewStat extends StatelessWidget {
  final String value;
  final String label;
  const _OverviewStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Job Post Card ──────────────────────────────────────────────
class _JobPostCard extends StatelessWidget {
  final JobModel job;
  const _JobPostCard({required this.job});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor; // 🌟 ប្រើ Theme Color

    return GestureDetector(
      onTap: () => _showJobDetail(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor, // 🌟 យកតាម Theme Background
          borderRadius: BorderRadius.circular(20),
          border: isDark ? Border.all(color: Colors.white10) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: _buildCompanyLogo(job.logoUrl, context),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.jobTitle,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).textTheme.titleMedium?.color,
                        ),
                      ),
                      Text(
                        job.location,
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).hintColor,
                        ),
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Divider(
              height: 1,
              color: Theme.of(context).dividerColor.withOpacity(0.1),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                _JobMetaChip(icon: Icons.schedule_rounded, label: job.timeType),
                _JobMetaChip(icon: Icons.laptop_rounded, label: job.workMode),
                _JobMetaChip(
                  icon: Icons.people_rounded,
                  label: '${job.vacancy} vacancy',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$${job.salaryMin.toStringAsFixed(0)} – \$${job.salaryMax.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? Colors.blue[300]
                              : primaryColor, // 🌟 ឲ្យភ្លឺបន្តិចពេល Dark Mode
                        ),
                      ),
                      Text(
                        job.salaryPeriod,
                        style: TextStyle(
                          fontSize: 11,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(
                      isDark ? 0.2 : 0.1,
                    ), // 🌟 សម្រួលពណ៌តាមពន្លឺ
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '0 applicants',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.blue[300] : primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showJobDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardColor, // 🌟 ស៊ីគ្នាជាមួយ Theme
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => _JobDetailSheet(job: job),
    );
  }

  Widget _buildCompanyLogo(String path, BuildContext context) {
    if (path.isEmpty) {
      return Icon(
        Icons.business_rounded,
        size: 26,
        color: Theme.of(context).hintColor,
      );
    } else if (path.startsWith('http')) {
      return Image.network(path, fit: BoxFit.cover);
    } else if (path.startsWith('/') || path.startsWith('file')) {
      return Image.file(File(path), fit: BoxFit.cover);
    } else {
      return Image.asset(path, fit: BoxFit.cover);
    }
  }
}

class _JobMetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _JobMetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: Theme.of(context).dividerColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Theme.of(context).hintColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Job Detail Sheet ───────────────────────────────────────────
class _JobDetailSheet extends StatelessWidget {
  final JobModel job;
  const _JobDetailSheet({required this.job});

  @override
  Widget build(BuildContext context) {
    final PostJobController jobCtrl = Get.find<PostJobController>();
    final textColor = Theme.of(context).textTheme.titleLarge?.color;
    final primaryColor = Theme.of(context).primaryColor;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      expand: false,
      builder: (_, ctrl) => Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                    Get.to(() => PostJobScreen(jobToEdit: job));
                  },
                  icon: Icon(
                    Icons.edit_rounded,
                    color: isDark ? Colors.blue[300] : Colors.blue,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Get.defaultDialog(
                      title: "Delete Job?",
                      middleText: "This action cannot be undone.",
                      textConfirm: "Delete",
                      textCancel: "Cancel",
                      buttonColor: Colors.redAccent,
                      confirmTextColor: Colors.white,
                      onConfirm: () {
                        Get.back();
                        jobCtrl.deleteJob(job.id);
                      },
                    );
                  },
                  icon: const Icon(
                    Icons.delete_rounded,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: ctrl,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    job.jobTitle,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    job.companyName,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? Colors.blue[300]
                          : primaryColor, // 🌟 ទាញពណ៌តាម Theme
                    ),
                  ),
                  const SizedBox(height: 24),
                  _SheetSection(
                    title: 'Description',
                    items: job.jobDescription,
                  ),
                  _SheetSection(
                    title: 'Qualifications',
                    items: job.minimumQualifications,
                  ),
                  Text(
                    'Required Skills',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: textColor, // 🌟
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: job.requiredSkills
                        .map(
                          (s) => _SkillTagDynamic(label: s),
                        ) // 🌟 ប្តូរឈ្មោះ Class
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'About',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: textColor, // 🌟
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    job.aboutCompany,
                    style: TextStyle(
                      color: Theme.of(context).hintColor,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SheetSection extends StatelessWidget {
  final String title;
  final List<String> items;
  const _SheetSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.titleLarge?.color, // 🌟
          ),
        ),
        const SizedBox(height: 8),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: CircleAvatar(
                    radius: 3,
                    backgroundColor: Theme.of(context).primaryColor, // 🌟
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(color: Theme.of(context).hintColor),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// 🌟 ប្តូរឈ្មោះពី _SkillTagBlue ទៅ _SkillTagDynamic ដើម្បីឲ្យត្រូវពេល Dark Mode
class _SkillTagDynamic extends StatelessWidget {
  final String label;
  const _SkillTagDynamic({required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.blue[300] : primaryColor,
        ),
      ),
    );
  }
}

class _PostJobFAB extends StatelessWidget {
  const _PostJobFAB();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => Get.to(() => const PostJobScreen()),
      backgroundColor: Theme.of(
        context,
      ).primaryColor, // 🌟 ទាញយកពណ៌ចេញពី Theme ដែលយើងបានកំណត់
      foregroundColor: Colors.white,
      label: const Text(
        'Post a Job',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      icon: const Icon(Icons.add_rounded),
    );
  }
}
