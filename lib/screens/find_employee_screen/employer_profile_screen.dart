// lib/screens/employer/employer_profile_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/data/company_data.dart';

class EmployerProfileScreen extends StatefulWidget {
  const EmployerProfileScreen({super.key});

  @override
  State<EmployerProfileScreen> createState() => _EmployerProfileScreenState();
}

class _EmployerProfileScreenState extends State<EmployerProfileScreen>
    with SingleTickerProviderStateMixin {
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
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  final job = sampleJob;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ── App bar with cover ──────────────────
              SliverAppBar(
                expandedHeight: 200,
                floating: false,
                pinned: true,
                backgroundColor: Colors.white,
                surfaceTintColor: Colors.transparent,
                automaticallyImplyLeading: false,
                actions: [
                  Container(
                    margin: const EdgeInsets.only(right: 16),
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: Color(0xFF2E5BFF),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Gradient cover
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF1A3A8F),
                              Color(0xFF2E5BFF),
                              Color(0xFF5B7FFF),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                      // Decorative circles
                      Positioned(
                        top: -30,
                        right: -20,
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.07),
                          ),
                        ),
                      ),
                      // Company logo centered
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 24),
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Image.asset(
                                  job.logo,
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.business_rounded,
                                    size: 36,
                                    color: Color(0xFF2E5BFF),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              job.company,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -0.4,
                              ),
                            ),
                            Text(
                              job.website,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.75),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Quick stats
                      _ProfileStatsRow(job: job),
                      const SizedBox(height: 24),

                      // About
                      _ProfileSection(
                        title: 'About Company',
                        child: Text(
                          job.about,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF555555),
                            height: 1.6,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Contact
                      _ProfileSection(
                        title: 'Contact Information',
                        child: Column(
                          children: job.contacts.map((c) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _ContactRow(contact: c),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Active jobs summary
                      _ProfileSection(
                        title: 'Active Positions',
                        child: Column(
                          children: allJobPosts.map((j) {
                            return _ActiveJobRow(job: j);
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Logout / settings
                      _SettingsSection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Profile Stats ──────────────────────────────────────────────
class _ProfileStatsRow extends StatelessWidget {
  final JobPost job;
  const _ProfileStatsRow({required this.job});

  @override
  Widget build(BuildContext context) {
    final totalApps = allJobPosts.expand((j) => j.applicants).length;
    final accepted = allJobPosts
        .expand((j) => j.applicants)
        .where((a) => a.status == ApplicationStatus.accepted)
        .length;

    return Row(
      children: [
        _ProfileStat(
          value: '${allJobPosts.length}',
          label: 'Jobs',
          color: const Color(0xFF2E5BFF),
        ),
        const _VDivider(),
        _ProfileStat(
          value: '$totalApps',
          label: 'Applicants',
          color: const Color(0xFFFFA000),
        ),
        const _VDivider(),
        _ProfileStat(
          value: '$accepted',
          label: 'Hired',
          color: const Color(0xFF16A34A),
        ),
        const _VDivider(),
        _ProfileStat(
          value: job.category,
          label: 'Category',
          color: const Color(0xFF8A8A8A),
        ),
      ],
    );
  }
}

class _VDivider extends StatelessWidget {
  const _VDivider();

  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 36, color: const Color(0xFFEEEEEE));
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _ProfileStat({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: Color(0xFF8A8A8A)),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Profile Section ────────────────────────────────────────────
class _ProfileSection extends StatelessWidget {
  final String title;
  final Widget child;
  const _ProfileSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E5BFF),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F0F0F),
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

// ── Contact Row ────────────────────────────────────────────────
class _ContactRow extends StatelessWidget {
  final Map<String, String> contact;
  const _ContactRow({required this.contact});

  IconData _iconFor(String type) {
    switch (type.toLowerCase()) {
      case 'email':
        return Icons.mail_outline_rounded;
      case 'telegram':
        return Icons.send_rounded;
      case 'phone':
        return Icons.phone_outlined;
      default:
        return Icons.link_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFF2E5BFF).withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _iconFor(contact['type'] ?? ''),
              size: 16,
              color: const Color(0xFF2E5BFF),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact['type'] ?? '',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF8A8A8A),
                  ),
                ),
                Text(
                  contact['value'] ?? '',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0F0F0F),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.copy_rounded, size: 16, color: Color(0xFFCCCCCC)),
        ],
      ),
    );
  }
}

// ── Active Job Row ─────────────────────────────────────────────
class _ActiveJobRow extends StatelessWidget {
  final JobPost job;
  const _ActiveJobRow({required this.job});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.work_outline_rounded,
              size: 18,
              color: const Color(0xFF2E5BFF),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.jobTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0F0F0F),
                  ),
                ),
                Text(
                  '${job.applicants.length} applicants · ${job.timeType}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8A8A8A),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: job.isActive
                  ? const Color(0xFF16A34A).withOpacity(0.10)
                  : const Color(0xFFEEEEEE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              job.isActive ? 'Active' : 'Closed',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: job.isActive
                    ? const Color(0xFF16A34A)
                    : const Color(0xFF8A8A8A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Settings Section ───────────────────────────────────────────
class _SettingsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.settings_outlined, 'Account Settings', const Color(0xFF555555)),
      (Icons.help_outline_rounded, 'Help & Support', const Color(0xFF555555)),
      (Icons.logout_rounded, 'Sign Out', const Color(0xFFDC2626)),
    ];

    return Container(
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
        children: List.generate(items.length, (i) {
          final (icon, label, color) = items[i];
          return Column(
            children: [
              if (i != 0) const Divider(height: 1, color: Color(0xFFF5F5F5)),
              ListTile(
                onTap: () {
                  if (label == 'Sign Out') {
                    _showLogoutDialog();
                  }
                },
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                title: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: color.withOpacity(0.4),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  void _showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.logout, color: Colors.redAccent),
            SizedBox(width: 10),
            Text(
              "Confirm Logout",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const Text(
          "Are you sure you want to log out of your account?",
          style: TextStyle(fontSize: 16),
        ),
        actionsPadding: const EdgeInsets.only(right: 16, bottom: 16),
        actions: [
          // ── ប៊ូតុង No (Cancel) ──
          TextButton(
            onPressed: () => Get.back(), // បិទផ្ទាំង Dialog វិញ
            child: const Text(
              "No, Cancel",
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),

          // ── ប៊ូតុង Yes (Logout) ──
          ElevatedButton(
            onPressed: () {
              Get.back(); // បិទផ្ទាំង Dialog ជាមុនសិន
              Get.find<AuthController>()
                  .logout(); // រួចទើបហៅមុខងារ Logout ពិតប្រាកដ
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text(
              "Yes, Logout",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      barrierDismissible:
          false, // ការពារកុំឱ្យចុចក្រៅផ្ទាំងហើយបិទ ត្រូវតែចុចប៊ូតុង
    );
  }
}
