import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/application_controller.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/application_screen/widget/application/application_card.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

import 'widget/application/animated_card.dart';
import 'widget/application/menu_button.dart';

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

  // Theme colors
  static const Color _ink = Color(0xFF1A1A1A);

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

  // List<Applicationslist> get _filtered {
  //   final all = applicationData
  //       .map((e) => Applicationslist.fromMap(e))
  //       .toList();
  //   if (_query.isEmpty) return all;
  //   return all
  //       .where(
  //         (a) =>
  //             a.title.toLowerCase().contains(_query) ||
  //             a.company.toLowerCase().contains(_query),
  //       )
  //       .toList();
  // }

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
    return Scaffold(
      backgroundColor: Colors.white,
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
                          Image.asset(AssetIcon.logo, height: 32),
                          const SizedBox(width: 8),
                          Text(
                            'Applications',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: _ink,
                              letterSpacing: -0.5,
                              height: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  MenuButton(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Search ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _SearchBar(controller: _searchController),
            ),

            const SizedBox(height: 20),

            // ── List ────────────────────────────────────────
            Expanded(
              child: Obx(() {
                final items = _filtered;
                return items.isEmpty
                    ? _EmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final app = items[index];
                          final delay = index * 80;
                          return AnimatedCard(
                            delay: delay,
                            child: ApplicationCard(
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

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  const _SearchBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A1A)),
        decoration: InputDecoration(
          hintText: 'Search jobs or companies…',
          hintStyle: TextStyle(color: const Color(0xFF8C8C8C), fontSize: 15),
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Image.asset(
              'assets/images/search-icon.png',
              width: 18,
              height: 18,
              color: const Color(0xFF8C8C8C),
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
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 48, color: Color(0xFFCCCCCC)),
          const SizedBox(height: 12),
          Text(
            'No results found',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF8C8C8C),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
