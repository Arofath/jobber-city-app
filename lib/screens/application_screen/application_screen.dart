import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/data/ds/applications.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/color_screen/application_theme_helper.dart';
import 'widget/application/animated_card.dart';

class ApplicationScreen extends StatefulWidget {
  const ApplicationScreen({super.key});

  @override
  State<ApplicationScreen> createState() => _ApplicationScreenState();
}

class _ApplicationScreenState extends State<ApplicationScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _animController;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
    _searchController.addListener(() {
      setState(() => _query = _searchController.text.toLowerCase());
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Applicationslist> get _filtered {
    final all = applicationData
        .map((e) => Applicationslist.fromMap(e))
        .toList();
    if (_query.isEmpty) return all;
    return all
        .where(
          (a) =>
              a.title.toLowerCase().contains(_query) ||
              a.company.toLowerCase().contains(_query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final items = _filtered;

    return Scaffold(
      backgroundColor: ApplicationThemeHelper.getScaffoldBg(isDark),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'applications_title'.tr, // ✅ Localized
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: ApplicationThemeHelper.getTitleColor(isDark),
                          letterSpacing: -0.5,
                          height: 1.3, // Legibility for Khmer
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: ApplicationThemeHelper.getCardBg(isDark),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.more_horiz_rounded,
                      color: ApplicationThemeHelper.getTitleColor(isDark),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _SearchBar(controller: _searchController),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: items.isEmpty
                  ? _EmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final app = items[index];
                        return AnimatedCard(
                          delay: index * 80,
                          child: _AppListCard(
                            application: app,
                            onTap: () {
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(
                                AppRoutes.ApplicationStage,
                                arguments: app,
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppListCard extends StatelessWidget {
  final Applicationslist application;
  final VoidCallback onTap;

  const _AppListCard({required this.application, required this.onTap});

  Color _statusColor(String status) {
    final s = status.toLowerCase();
    if (s.contains('accept')) return const Color(0xFF22C55E);
    if (s.contains('reject')) return const Color(0xFFEF4444);
    if (s.contains('pending')) return const Color(0xFFF59E0B);
    return const Color(0xFF246BFD);
  }

  // ✅ Maps raw status to Translation Keys
  String _statusLabelKey(String status) {
    final s = status.toLowerCase();
    if (s.contains('accept')) return 'app_accepted';
    if (s.contains('reject')) return 'app_rejected';
    if (s.contains('pending')) return 'app_pending';
    return 'app_sent';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF1E2130) : Colors.white;
    final titleColor = isDark ? Colors.white : const Color(0xFF111827);
    final subColor = isDark ? const Color(0xFF8A94A6) : const Color(0xFF6B7280);
    final logoBg = isDark ? const Color(0xFF262A3A) : const Color(0xFFF3F4F6);

    final statusColor = _statusColor(application.status);
    final statusKey = _statusLabelKey(application.status);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? const Color(0xFF2C2F3E) : const Color(0xFFE5E7EB),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: logoBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Image.asset(
                  application.logo,
                  width: application.width ?? 32,
                  height: application.height ?? 32,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    application.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                      height: 1.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    application.company,
                    style: TextStyle(fontSize: 13, color: subColor),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      statusKey.tr, // ✅ Localized
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: isDark ? const Color(0xFF8A94A6) : const Color(0xFFD1D5DB),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  const _SearchBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hintColor = ApplicationThemeHelper.getHintColor(isDark);

    return Container(
      decoration: BoxDecoration(
        color: ApplicationThemeHelper.getSearchFieldBg(isDark),
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          fontSize: 15,
          color: ApplicationThemeHelper.getBodyText(isDark),
        ),
        decoration: InputDecoration(
          hintText: 'search_hint'.tr, // ✅ Localized
          hintStyle: TextStyle(color: hintColor, fontSize: 15, height: 1.4),
          prefixIcon: Icon(Icons.search, size: 20, color: hintColor),
          suffixIcon: Icon(Icons.tune_rounded, size: 20, color: hintColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 48,
            color: ApplicationThemeHelper.getHintColor(isDark),
          ),
          const SizedBox(height: 12),
          Text(
            'no_results'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 16,
              color: ApplicationThemeHelper.getSubtitleColor(isDark),
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
