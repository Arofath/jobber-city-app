import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/application_controller.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/application_screen/widget/application/application_card.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

import 'widget/application/animated_card.dart';
import 'widget/application/menu_button.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;

  static Color border(bool d) =>
      d ? const Color(0xFF383838) : Colors.transparent;
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF1A1A1A);
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF8C8C8C);
  static Color searchBg(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
}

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

  final ApplicationController appCtrl = Get.put(ApplicationController());

  List<Applicationslist> get _filtered {
    // យកទិន្នន័យពី Controller មកច្រោះ
    final all = appCtrl.appliedJobsList;
    if (_query.isEmpty) return all.toList();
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
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark), // 🌟 ពណ៌ផ្ទៃខាងក្រោយអេក្រង់
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            AssetIcon.logo,
                            height: 32,
                            // បើ Logo ត្រូវការដូរពណ៌តាម Dark Mode: color: isDark ? Colors.white : null
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Applications',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
                              letterSpacing: -0.5,
                              height: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const MenuButton(), // ⚠️ ត្រូវប្រាកដថា MenuButton ក៏បាន Update Dark Mode រួចរាល់
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Search ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _SearchBar(
                controller: _searchController,
                isDark: isDark,
              ), // 🌟 បញ្ជូន isDark
            ),

            const SizedBox(height: 20),

            // ── List ────────────────────────────────────────
            Expanded(
              child: Obx(() {
                final items = _filtered;
                return items.isEmpty
                    ? _EmptyState(isDark: isDark) // 🌟 បញ្ជូន isDark
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final app = items[index];
                          final delay = index * 80;
                          return AnimatedCard(
                            delay: delay,
                            child: ApplicationCard(
                              // ⚠️ ត្រូវប្រាកដថា ApplicationCard បាន Update រួចរាល់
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
                      );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Search Bar ─────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final bool isDark;
  const _SearchBar({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _Tok.searchBg(isDark), // 🌟 ពណ៌ Background របស់ប្រអប់ Search
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _Tok.border(isDark), // 🌟 ពណ៌បន្ទាត់គែម
          width: 0.75,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              isDark ? 0.25 : 0.05,
            ), // ដំឡើងស្រមោលពេល Dark
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          fontSize: 15,
          color: _Tok.ink(isDark), // 🌟 ពណ៌អក្សរពេលវាយ
        ),
        decoration: InputDecoration(
          hintText: 'Search jobs or companies…',
          hintStyle: TextStyle(
            color: _Tok.sub(isDark), // 🌟 ពណ៌ Hint Text
            fontSize: 15,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Image.asset(
              'assets/images/search-icon.png',
              width: 18,
              height: 18,
              color: _Tok.sub(isDark), // 🌟 ពណ៌ Search Icon
              errorBuilder: (_, __, ___) =>
                  Icon(Icons.search_rounded, size: 20, color: _Tok.sub(isDark)),
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 48,
            minHeight: 48,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 4,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
      ),
    );
  }
}

// ── Empty State ───────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  final bool isDark;
  const _EmptyState({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 48,
            color: isDark
                ? const Color(0xFF383838)
                : const Color(0xFFCCCCCC), // 🌟 ពណ៌ Icon
          ),
          const SizedBox(height: 12),
          Text(
            'No results found',
            style: TextStyle(
              fontSize: 16,
              color: _Tok.sub(isDark), // 🌟 ពណ៌អក្សរ
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
