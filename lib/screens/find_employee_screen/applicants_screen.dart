// lib/screens/employer/applicants_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/employer_application_controller.dart';
import 'package:jobber_city_app/utils/dynamic_image.dart';
import 'package:open_filex/open_filex.dart';

class ApplicantsScreen extends StatefulWidget {
  const ApplicantsScreen({super.key});

  @override
  State<ApplicantsScreen> createState() => _ApplicantsScreenState();
}

class _ApplicantsScreenState extends State<ApplicantsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  final EmployerApplicationController employerCtrl = Get.put(
    EmployerApplicationController(),
  );
  final AuthController authCtrl = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);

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
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color accentColor = const Color(0xFF2E5BFF);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      appBar: _buildAppBar(context, isDark),
      body: Obx(() {
        if (employerCtrl.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: accentColor));
        }

        return Column(
          children: [
            _StatsRow(
              pending: _pending.length,
              accepted: _accepted.length,
              rejected: _rejected.length,
            ),

            // Tab bar logic
            Container(
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.05)
                    : const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tabCtrl,
                labelColor: Colors.white,
                unselectedLabelColor: isDark
                    ? Colors.white54
                    : const Color(0xFF8A8A8A),
                indicator: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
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

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    return AppBar(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      title: Text(
        'Applicants',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: isDark ? Colors.white : const Color(0xFF0F0F0F),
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
                  color: isDark
                      ? Colors.white.withOpacity(0.08)
                      : const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.notifications_outlined,
                  size: 20,
                  color: isDark ? Colors.white : const Color(0xFF0F0F0F),
                ),
              ),
              const Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: Color(0xFF2E5BFF),
                ),
              ),
            ],
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: isDark ? Colors.white10 : const Color(0xFFF0F0F0),
        ),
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

class _StatsRow extends StatelessWidget {
  final int pending, accepted, rejected;
  const _StatsRow({
    required this.pending,
    required this.accepted,
    required this.rejected,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.03)
              : const Color(0xFFF8F9FF),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isDark ? Colors.white10 : const Color(0xFFEEEEEE),
          ),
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

class _StatCell extends StatelessWidget {
  final String value, label;
  final Color color;
  const _StatCell({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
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
            style: TextStyle(
              fontSize: 11,
              color: isDark ? Colors.white54 : const Color(0xFF8A8A8A),
            ),
          ),
        ],
      ),
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 30,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white10
        : const Color(0xFFEEEEEE),
  );
}

class _ApplicantList extends StatelessWidget {
  final List<Map<String, dynamic>> applicants;
  final bool showActions;
  final ValueChanged<int> onAccept, onReject;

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
            Icon(Icons.inbox_rounded, size: 52, color: Colors.grey[500]),
            const SizedBox(height: 12),
            const Text(
              'No applicants here',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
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

class _ApplicantCard extends StatelessWidget {
  final Map<String, dynamic> applicant;
  final bool showActions;
  final VoidCallback onAccept, onReject;

  const _ApplicantCard({
    required this.applicant,
    required this.showActions,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final String education = applicant['education'] ?? 'University Graduate';
    final String experience = applicant['experience'] ?? '1-3 Years Exp';
    final List<String> skills = applicant['skills'] != null
        ? List<String>.from(applicant['skills'])
        : ['Hardworking', 'Fast Learner'];

    return GestureDetector(
      onTap: () => _showApplicantDetail(context, education, experience, skills),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.transparent,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withOpacity(0.2)
                  : Colors.black.withOpacity(0.05),
              blurRadius: 10,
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
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white10 : const Color(0xFFEEF2FF),
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child:
                        applicant['photo_url'] != null &&
                            applicant['photo_url'].toString().isNotEmpty
                        ? DynamicImage(
                            path: applicant['photo_url'],
                            fit: BoxFit.cover,
                            borderRadius: 0,
                          )
                        : Icon(
                            Icons.person,
                            color: isDark ? Colors.white54 : Colors.grey,
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${applicant['first_name'] ?? ''} ${applicant['last_name'] ?? ''}"
                            .trim(),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      Text(
                        'Applied for ${applicant['jobTitle'] ?? 'Job'}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                _StatusBadge(status: applicant['status'] ?? 'Pending'),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _InfoChip(icon: Icons.school_outlined, label: education),
                const SizedBox(width: 8),
                _InfoChip(icon: Icons.work_outline, label: experience),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: skills.map((s) => _SkillTag(label: s)).toList(),
            ),
            if (showActions) ...[
              const SizedBox(height: 14),
              Divider(
                height: 1,
                color: isDark ? Colors.white10 : const Color(0xFFF0F0F0),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _ActionButton(
                      label: 'Reject',
                      icon: Icons.close,
                      color: Colors.red,
                      isOutline: true,
                      onTap: onReject,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ActionButton(
                      label: 'Accept',
                      icon: Icons.check,
                      color: const Color(0xFF2E5BFF),
                      isOutline: false,
                      onTap: onAccept,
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
    String edu,
    String exp,
    List<String> skills,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ApplicantDetailSheet(
        applicant: applicant,
        education: edu,
        experience: exp,
        skills: skills,
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color = status == 'Accepted'
        ? Colors.green
        : (status == 'Rejected' ? Colors.red : Colors.orange);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isOutline;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.isOutline,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: isOutline ? color.withOpacity(0.08) : color,
          borderRadius: BorderRadius.circular(10),
          border: isOutline ? Border.all(color: color.withOpacity(0.3)) : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: isOutline ? color : Colors.white),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isOutline ? color : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ApplicantDetailSheet extends StatelessWidget {
  final Map<String, dynamic> applicant;
  final String education, experience;
  final List<String> skills;

  const _ApplicantDetailSheet({
    required this.applicant,
    required this.education,
    required this.experience,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final String name =
        "${applicant['first_name'] ?? ''} ${applicant['last_name'] ?? ''}"
            .trim();

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      builder: (_, scrollCtrl) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: ListView(
            controller: scrollCtrl,
            padding: const EdgeInsets.all(24),
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.blue[50],
                    child: ClipOval(
                      child: DynamicImage(path: applicant['photo_url'] ?? ''),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      Text(
                        applicant['jobTitle'] ?? 'Job Applicant',
                        style: const TextStyle(
                          color: Color(0xFF2E5BFF),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _DetailItem(title: 'Education', value: education),
              _DetailItem(title: 'Experience', value: experience),
              const SizedBox(height: 16),
              const Text(
                'Skills',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: skills.map((s) => _SkillTag(label: s)).toList(),
              ),
              const SizedBox(height: 30),
              if (applicant['cv_path'] != null)
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? Colors.blueAccent
                          : Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => OpenFilex.open(applicant['cv_path']),
                    icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
                    label: const Text(
                      'View Resume / CV',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _DetailItem extends StatelessWidget {
  final String title, value;
  const _DetailItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            '$title: ',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 13, color: Colors.grey),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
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
        color: const Color(0xFF2E5BFF).withOpacity(0.1),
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
