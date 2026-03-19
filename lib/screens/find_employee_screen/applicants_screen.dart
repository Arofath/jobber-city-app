// lib/screens/employer/applicants_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/employer_application_controller.dart';
import 'package:jobber_city_app/utils/dynamic_image.dart';
import 'package:open_filex/open_filex.dart';
// 🌟 កុំភ្លេច Import EmployerAppController របស់អ្នក
// import 'package:jobber_city_app/controllers/employer_app_controller.dart';

class ApplicantsScreen extends StatefulWidget {
  const ApplicantsScreen({super.key});

  @override
  State<ApplicantsScreen> createState() => _ApplicantsScreenState();
}

class _ApplicantsScreenState extends State<ApplicantsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  // ១. ហៅ Controllers មកប្រើប្រាស់
  final EmployerApplicationController employerCtrl = Get.put(
    EmployerApplicationController(),
  );
  final AuthController authCtrl = Get.find<AuthController>();

  static const Color _accent = Color(0xFF2E5BFF);
  static const Color _ink = Color(0xFF0F0F0F);
  static const Color _muted = Color(0xFF8A8A8A);
  static const Color _green = Color(0xFF16A34A);
  static const Color _red = Color(0xFFDC2626);

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);

    // ២. ទាញទិន្នន័យពិតប្រាកដពី Database តាមរយៈ ID របស់ថៅកែ
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (authCtrl.isLoggedIn) {
        employerCtrl.fetchApplicants(authCtrl.userId);
      }
    });
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  // ៣. បំបែកទិន្នន័យតាម Status ចេញពី Controller
  List<Map<String, dynamic>> get _pending => employerCtrl.applicantList
      .where((a) => a['status'] == 'Pending')
      .toList();
  List<Map<String, dynamic>> get _accepted => employerCtrl.applicantList
      .where((a) => a['status'] == 'Accepted')
      .toList();
  List<Map<String, dynamic>> get _rejected => employerCtrl.applicantList
      .where((a) => a['status'] == 'Rejected')
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Obx(() {
        // បង្ហាញ Loading ពេលកំពុងទាញទិន្នន័យពី Database
        if (employerCtrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: _accent));
        }

        return Column(
          children: [
            // Stats row
            _StatsRow(
              pending: _pending.length,
              accepted: _accepted.length,
              rejected: _rejected.length,
            ),

            // Tab bar
            Container(
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tabCtrl,
                labelColor: Colors.white,
                unselectedLabelColor: _muted,
                indicator: BoxDecoration(
                  color: _accent,
                  borderRadius: BorderRadius.circular(10),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                padding: const EdgeInsets.all(4),
                tabs: [
                  _CountTab(label: 'Pending', count: _pending.length),
                  _CountTab(label: 'Accepted', count: _accepted.length),
                  _CountTab(label: 'Rejected', count: _rejected.length),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Tab views
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  _ApplicantList(
                    applicants: _pending,
                    showActions: true,
                    onAccept: (id) => employerCtrl.updateStatus(id, 'Accepted'),
                    onReject: (id) => employerCtrl.updateStatus(id, 'Rejected'),
                  ),
                  _ApplicantList(
                    applicants: _accepted,
                    showActions: false,
                    onAccept: (_) {},
                    onReject: (_) {},
                  ),
                  _ApplicantList(
                    applicants: _rejected,
                    showActions: false,
                    onAccept: (_) {},
                    onReject: (_) {},
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      title: const Text(
        'Applicants',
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
          child: Stack(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  size: 20,
                  color: Color(0xFF0F0F0F),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2E5BFF),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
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

class _CountTab extends StatelessWidget {
  final String label;
  final int count;
  const _CountTab({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label),
          if (count > 0) ...[
            const SizedBox(width: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Stats Row ──────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  final int pending;
  final int accepted;
  final int rejected;
  const _StatsRow({
    required this.pending,
    required this.accepted,
    required this.rejected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FF),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Row(
          children: [
            _StatCell(
              value: '${pending + accepted + rejected}',
              label: 'Total',
              color: const Color(0xFF2E5BFF),
            ),
            _VertDivider(),
            _StatCell(
              value: '$pending',
              label: 'Pending',
              color: const Color(0xFFFFA000),
            ),
            _VertDivider(),
            _StatCell(
              value: '$accepted',
              label: 'Accepted',
              color: const Color(0xFF16A34A),
            ),
            _VertDivider(),
            _StatCell(
              value: '$rejected',
              label: 'Rejected',
              color: const Color(0xFFDC2626),
            ),
          ],
        ),
      ),
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 30, color: const Color(0xFFEEEEEE));
}

class _StatCell extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _StatCell({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF8A8A8A)),
          ),
        ],
      ),
    );
  }
}

// ── Applicant List ─────────────────────────────────────────────
class _ApplicantList extends StatelessWidget {
  final List<Map<String, dynamic>> applicants;
  final bool showActions;
  final ValueChanged<int> onAccept;
  final ValueChanged<int> onReject;

  const _ApplicantList({
    required this.applicants,
    required this.showActions,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    if (applicants.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inbox_rounded, size: 52, color: Colors.grey[300]),
            const SizedBox(height: 12),
            const Text(
              'No applicants here',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8A8A8A),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
      physics: const BouncingScrollPhysics(),
      itemCount: applicants.length,
      itemBuilder: (context, i) {
        return _ApplicantCard(
          applicant: applicants[i],
          showActions: showActions,
          onAccept: () => onAccept(applicants[i]['id'] as int),
          onReject: () => onReject(applicants[i]['id'] as int),
        );
      },
    );
  }
}

// ── Applicant Card ─────────────────────────────────────────────
class _ApplicantCard extends StatelessWidget {
  final Map<String, dynamic> applicant;
  final bool showActions;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const _ApplicantCard({
    required this.applicant,
    required this.showActions,
    required this.onAccept,
    required this.onReject,
  });

  Color get _statusColor {
    switch (applicant['status']) {
      case 'Accepted':
        return const Color(0xFF16A34A);
      case 'Rejected':
        return const Color(0xFFDC2626);
      default:
        return const Color(0xFFFFA000);
    }
  }

  // អនុគមន៍ជំនួយសម្រាប់ទាញយកឈ្មោះពេញ
  String get _fullName {
    String fn = applicant['first_name']?.toString() ?? '';
    String ln = applicant['last_name']?.toString() ?? '';
    String name = "$fn $ln".trim();
    return name.isEmpty ? 'Unknown Candidate' : name;
  }

  // អនុគមន៍ជំនួយសម្រាប់ទាញយកកាលបរិច្ឆេទ
  String get _formattedDate {
    String dateStr = applicant['applied_at']?.toString() ?? '';
    if (dateStr.isNotEmpty && dateStr.length >= 10) {
      return dateStr.substring(0, 10); // យកត្រឹម YYYY-MM-DD
    }
    return 'Recently';
  }

  @override
  Widget build(BuildContext context) {
    // ដាក់ទិន្នន័យបណ្តោះអាសន្នសម្រាប់ Education & Experience បើ DB មិនទាន់មាន
    String education = applicant['education'] ?? 'University Graduate';
    String experience = applicant['experience'] ?? '1-3 Years Exp';

    // បំប្លែង skills ទៅជា List
    List<String> skills = [];
    if (applicant['skills'] != null) {
      skills = List<String>.from(applicant['skills']);
    } else {
      skills = ['Hardworking', 'Fast Learner']; // Default Placeholder
    }

    return GestureDetector(
      onTap: () => _showApplicantDetail(context, education, experience, skills),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.055),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row
            Row(
              children: [
                // Avatar
                // lib/screens/employer/applicants_screen.dart (ផ្នែក _ApplicantCard)
                Container(
                  width: 64, // ទំហំសរុប (ស្មើនឹង radius: 32 គុណនឹង 2)
                  height: 64,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEEF2FF), // ពណ៌ផ្ទៃខាងក្រោយ
                    shape: BoxShape.circle, // ធ្វើឱ្យប្រអប់នេះមានរាងមូល
                  ),
                  // ប្រើប្រាស់ ClipOval ដើម្បីកាត់ DynamicImage ឱ្យទៅជារាងមូល
                  child: ClipOval(
                    // ឆែកមើលថាតើមាន photo_url ដែរឬទេ
                    child:
                        applicant['photo_url'] != null &&
                            applicant['photo_url'].toString().isNotEmpty
                        ? DynamicImage(
                            path:
                                applicant['photo_url'], // 🌟 ប្រើ class DynamicImage របស់អ្នក!
                            width: 64,
                            height: 64,
                            fit: BoxFit.cover, // ធ្វើឱ្យរូបភាពពេញប្រអប់
                            // យើងមិនបាច់ប្រើ borderRadius របស់វាទេ ព្រោះ ClipOval កាត់វារួចហើយ
                            borderRadius: 0,
                          )
                        : const Icon(
                            // បើគ្មានរូប បង្ហាញ Icon សញ្ញា Person
                            Icons.person,
                            size: 30,
                            color: Colors.grey,
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _fullName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F0F0F),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Applied for ${applicant['jobTitle'] ?? 'Job'}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8A8A8A),
                        ),
                      ),
                    ],
                  ),
                ),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    applicant['status'] ?? 'Pending',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _statusColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Info chips
            Row(
              children: [
                _InfoChip(icon: Icons.school_outlined, label: education),
                const SizedBox(width: 8),
                _InfoChip(icon: Icons.work_outline_rounded, label: experience),
              ],
            ),

            const SizedBox(height: 10),

            // Skills
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: skills.map((s) => _SkillTag(label: s)).toList(),
            ),

            // Action buttons (only for pending)
            if (showActions) ...[
              const SizedBox(height: 14),
              const Divider(height: 1, color: Color(0xFFF0F0F0)),
              const SizedBox(height: 12),
              Row(
                children: [
                  // Reject
                  Expanded(
                    child: GestureDetector(
                      onTap: onReject,
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC2626).withOpacity(0.07),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFDC2626).withOpacity(0.2),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.close_rounded,
                              size: 16,
                              color: Color(0xFFDC2626),
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Reject',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFDC2626),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Accept
                  Expanded(
                    child: GestureDetector(
                      onTap: onAccept,
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF2E5BFF).withOpacity(0.30),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Accept',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showApplicantDetail(
    BuildContext context,
    String education,
    String experience,
    List<String> skills,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => _ApplicantDetailSheet(
        applicant: applicant,
        fullName: _fullName,
        date: _formattedDate,
        education: education,
        experience: experience,
        skills: skills,
      ),
    );
  }
}

// ── Applicant Detail Sheet ─────────────────────────────────────
class _ApplicantDetailSheet extends StatelessWidget {
  final Map<String, dynamic> applicant;
  final String fullName;
  final String date;
  final String education;
  final String experience;
  final List<String> skills;

  const _ApplicantDetailSheet({
    required this.applicant,
    required this.fullName,
    required this.date,
    required this.education,
    required this.experience,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      expand: false,
      builder: (_, scrollCtrl) {
        return Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFDDDDDD),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: scrollCtrl,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          width: 64, // ទំហំសរុប (ស្មើនឹង radius: 32 គុណនឹង 2)
                          height: 64, // ទំហំសរុប (ស្មើនឹង radius: 32 គុណនឹង 2)
                          decoration: const BoxDecoration(
                            color: Color(
                              0xFFEEF2FF,
                            ), // ពណ៌ផ្ទៃខាងក្រោយ ដូចដែលអ្នកចង់បាន
                            shape: BoxShape.circle, // ធ្វើឱ្យប្រអប់នេះមានរាងមូល
                          ),
                          // ប្រើប្រាស់ ClipOval ដើម្បីកាត់ DynamicImage ឱ្យទៅជារាងមូល
                          child: ClipOval(
                            child:
                                applicant['photo_url'] != null &&
                                    applicant['photo_url'].toString().isNotEmpty
                                ? DynamicImage(
                                    path: applicant['photo_url'],
                                    width: 64,
                                    height: 64,
                                    fit: BoxFit.cover,
                                    // យើងមិនបាច់ប្រើ borderRadius របស់វាទេ ព្រោះ ClipOval កាត់វារួចហើយ
                                    borderRadius: 0,
                                  )
                                : const Icon(
                                    Icons.person,
                                    size: 30,
                                    color: Colors.grey,
                                  ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                fullName,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F0F0F),
                                  letterSpacing: -0.4,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                applicant['jobTitle'] ?? 'Applicant',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF2E5BFF),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _DetailSection(title: 'Education', value: education),
                    const SizedBox(height: 12),
                    _DetailSection(title: 'Experience', value: experience),
                    const SizedBox(height: 16),
                    const Text(
                      'Skills',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF8A8A8A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: skills.map((s) => _SkillTag(label: s)).toList(),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FF),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFEEEEEE)),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_rounded,
                            size: 16,
                            color: Color(0xFF8A8A8A),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Applied $date',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF555555),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // ប៊ូតុងសម្រាប់មើល CV ពិតប្រាកដ
                    if (applicant['cv_path'] != null)
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final String? path = applicant['cv_path'];

                            if (path != null && path.isNotEmpty) {
                              // ប្រើ open_filex ដើម្បីបើក File តាម Path ដែលមាន
                              final result = await OpenFilex.open(path);

                              // បើទូរស័ព្ទអត់មានកម្មវិធីមើល PDF ឬ File បាត់ វានឹងលោត Error ប្រាប់
                              if (result.type != ResultType.done) {
                                Get.snackbar(
                                  "មិនអាចបើកបានទេ",
                                  "មូលហេតុ: ${result.message}",
                                  backgroundColor: Colors.redAccent,
                                  colorText: Colors.white,
                                );
                              }
                            } else {
                              Get.snackbar(
                                "Error",
                                "មិនមានឯកសារ CV ភ្ជាប់មកជាមួយទេ។",
                              );
                            }
                          },
                          icon: const Icon(
                            Icons.picture_as_pdf,
                            color: Colors.white,
                          ),
                          label: const Text(
                            "View Resume / CV",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0F0F0F),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final String value;
  const _DetailSection({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$title: ',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF8A8A8A),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xFF0F0F0F),
          ),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: const Color(0xFF8A8A8A)),
          const SizedBox(width: 5),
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

class _SkillTag extends StatelessWidget {
  final String label;
  const _SkillTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF2E5BFF).withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2E5BFF),
        ),
      ),
    );
  }
}
