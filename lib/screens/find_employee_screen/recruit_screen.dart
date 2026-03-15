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
      backgroundColor: Colors.white,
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
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Overview card
                  _OverviewCard(jobs: myJobs.toList()),
                  const SizedBox(height: 24),

                  // Section title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Active Job Posts',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F0F0F),
                          letterSpacing: -0.2,
                        ),
                      ),
                      Text(
                        '${myJobs.length} posts',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF8A8A8A),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Job post cards
                  if (myJobs.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Text("You haven't posted any jobs yet."),
                      ),
                    )
                  else
                    ...myJobs.map((job) => _JobPostCard(job: job)),
                ],
              ),
            );
          }),
        ),
      ),
      floatingActionButton: _PostJobFAB(),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      title: const Text(
        'Recruit',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Color(0xFF0F0F0F),
          letterSpacing: -0.4,
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.filter_list_rounded,
            size: 20,
            color: Color(0xFF0F0F0F),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: const Color(0xFFF0F0F0)),
      ),
    );
  }
}

// ── Overview Card ──────────────────────────────────────────────
// ── Overview Card ──────────────────────────────────────────────
class _OverviewCard extends StatelessWidget {
  final List<JobModel> jobs; // 🌟 ទទួលយកបញ្ជីការងារពិតប្រាកដ

  const _OverviewCard({required this.jobs});

  @override
  Widget build(BuildContext context) {
    // គណនាទិន្នន័យពិតចេញពី List ដែលមាន
    final int totalJobPosts = jobs.length;

    // បូកបញ្ចូលចំនួន Vacancy ពីគ្រប់ការងារទាំងអស់
    final int totalVacancies = jobs.fold<int>(
      0,
      (sum, job) => sum + job.vacancy,
    );

    // ដាក់ 0 សិន ព្រោះ Database មិនទាន់មាន Table ផ្ទុកអ្នកដាក់ពាក្យ
    final int totalApplicants = 0;

    // ទាញយកឈ្មោះក្រុមហ៊ុនពីការងារដំបូងគេ (បើមាន)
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
            color: const Color(0xFF2E5BFF).withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // រង្វង់ Background សម្រាប់ Design
          Positioned(
            top: -20,
            right: -10,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.business_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    companyName, // 🌟 បង្ហាញឈ្មោះក្រុមហ៊ុន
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
                  _OverviewStat(
                    value: '$totalJobPosts', // 🌟 ចំនួនការងារ
                    label: 'Job Posts',
                  ),
                  const SizedBox(width: 12),
                  _OverviewStat(
                    value: '$totalApplicants', // 🌟 ចំនួនអ្នកដាក់ពាក្យ
                    label: 'Applicants',
                  ),
                  const SizedBox(width: 12),
                  _OverviewStat(
                    value: '$totalVacancies', // 🌟 ចំនួន Vacancy សរុប
                    label: 'Vacancies',
                  ),
                ],
              ),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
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
              color: Colors.white.withOpacity(0.75),
            ),
          ),
        ],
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
    // final pending = job.applicants
    //     .where((a) => a.status == ApplicationStatus.pending)
    //     .length;
    // final accepted = job.applicants
    //     .where((a) => a.status == ApplicationStatus.accepted)
    //     .length;
    final int pending = 0;
    final int totalApplicants = 0;

    return GestureDetector(
      onTap: () => _showJobDetail(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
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
                // Logo
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Center(child: _buildCompanyLogo(job.logoUrl)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.jobTitle,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F0F0F),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        job.location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8A8A8A),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Active badge
                // Container(
                //   padding: const EdgeInsets.symmetric(
                //     horizontal: 10,
                //     vertical: 4,
                //   ),
                //   decoration: BoxDecoration(
                //     color: job.isActive
                //         ? const Color(0xFF16A34A).withOpacity(0.10)
                //         : const Color(0xFFEEEEEE),
                //     borderRadius: BorderRadius.circular(20),
                //   ),
                //   child: Text(
                //     job.isActive ? 'Active' : 'Closed',
                //     style: TextStyle(
                //       fontSize: 11,
                //       fontWeight: FontWeight.w700,
                //       color: job.isActive
                //           ? const Color(0xFF16A34A)
                //           : const Color(0xFF8A8A8A),
                //     ),
                //   ),
                // ),
              ],
            ),

            const SizedBox(height: 14),
            const Divider(height: 1, color: Color(0xFFF0F0F0)),
            const SizedBox(height: 12),

            // Meta chips row
            Row(
              children: [
                _JobMetaChip(icon: Icons.schedule_rounded, label: job.timeType),
                const SizedBox(width: 8),
                _JobMetaChip(icon: Icons.laptop_rounded, label: job.workMode),
                const SizedBox(width: 8),
                _JobMetaChip(
                  icon: Icons.people_rounded,
                  label: '${job.vacancy} vacancy',
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Salary + applicant progress
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$${job.salaryMin.toStringAsFixed(0)} – \$${job.salaryMax.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2E5BFF),
                        ),
                      ),
                      Text(
                        job.salaryPeriod,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF8A8A8A),
                        ),
                      ),
                    ],
                  ),
                ),
                // Applicant count
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FF),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFEEEEEE)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.people_alt_rounded,
                        size: 14,
                        color: Color(0xFF2E5BFF),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        //'${job.applicants.length} applicants',
                        '$totalApplicants applicants',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2E5BFF),
                        ),
                      ),
                      if (pending > 0) ...[
                        const SizedBox(width: 6),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFA000),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '$pending pending',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFFFFA000),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Text(
              job.postedAt,
              style: const TextStyle(fontSize: 11, color: Color(0xFFAAAAAA)),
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
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => _JobDetailSheet(job: job),
    );
  }

  // បង្កើតអនុគមន៍តូចមួយសម្រាប់បង្ហាញរូបភាពឱ្យត្រូវតាមប្រភេទរបស់វា
  Widget _buildCompanyLogo(String path) {
    if (path.isEmpty) {
      // បើគ្មានរូបភាព បង្ហាញ Icon ជំនួស
      return const Icon(
        Icons.business_rounded,
        size: 26,
        color: Color(0xFF8A8A8A),
      );
    } else if (path.startsWith('http') || path.startsWith('https')) {
      // បើជា Link ពី Internet
      return Image.network(path, fit: BoxFit.cover);
    } else if (path.startsWith('/data') || path.startsWith('file://')) {
      // បើជារូបភាពរើសពីទូរស័ព្ទ (Local File) 🌟 នេះជាចំណុចដោះស្រាយ Error របស់អ្នក
      return Image.file(File(path), fit: BoxFit.cover);
    } else {
      // បើជា Asset ធម្មតា (ឧ. assets/images/logo.png)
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
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: const Color(0xFF8A8A8A)),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF555555),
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
              color: const Color(0xFFDDDDDD),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {
                    Get.back(); // បិទ Sheet នេះសិន
                    Get.to(
                      () => PostJobScreen(jobToEdit: job),
                    ); // បើកទំព័រ Post ក្នុង Mode កែប្រែ
                  },
                  icon: const Icon(
                    Icons.edit_rounded,
                    size: 18,
                    color: Colors.blue,
                  ),
                  label: const Text(
                    'Edit',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    // បង្ហាញផ្ទាំងបញ្ជាក់មុននឹងលុប (Confirmation Dialog)
                    Get.defaultDialog(
                      title: "Delete Job?",
                      middleText:
                          "Are you sure you want to delete this job post?",
                      textConfirm: "Delete",
                      confirmTextColor: Colors.white,
                      textCancel: "Cancel",
                      buttonColor: Colors.redAccent,
                      onConfirm: () {
                        Get.back(); // បិទ Dialog
                        jobCtrl.deleteJob(job.id); // ហៅមុខងារលុប
                      },
                    );
                  },
                  icon: const Icon(
                    Icons.delete_rounded,
                    size: 18,
                    color: Colors.redAccent,
                  ),
                  label: const Text(
                    'Delete',
                    style: TextStyle(color: Colors.redAccent),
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
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F0F0F),
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    job.companyName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E5BFF),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SheetSection(
                    title: 'Description',
                    items: job.jobDescription,
                  ),
                  const SizedBox(height: 16),
                  _SheetSection(
                    title: 'Qualifications',
                    items: job.minimumQualifications,
                  ),
                  const SizedBox(height: 16),
                  _SheetSection(
                    title: 'Perks & Benefits',
                    items: job.perksAndBenefits,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Required Skills',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F0F0F),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: job.requiredSkills
                        .map((s) => _SkillTagBlue(label: s))
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'About',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F0F0F),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    job.aboutCompany,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF555555),
                      height: 1.6,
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
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F0F0F),
          ),
        ),
        const SizedBox(height: 8),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E5BFF),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF555555),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SkillTagBlue extends StatelessWidget {
  final String label;
  const _SkillTagBlue({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF2E5BFF).withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2E5BFF),
        ),
      ),
    );
  }
}

// ── Post Job FAB ───────────────────────────────────────────────
class _PostJobFAB extends StatefulWidget {
  @override
  State<_PostJobFAB> createState() => _PostJobFABState();
}

class _PostJobFABState extends State<_PostJobFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.93).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) => _ctrl.reverse(),
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2E5BFF).withOpacity(0.40),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: GestureDetector(
            onTap: () {
              Get.to(() => const PostJobScreen());
            },
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text(
                  'Post a Job',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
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
