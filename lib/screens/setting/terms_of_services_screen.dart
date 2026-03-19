import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsOfServicesScreen extends StatelessWidget {
  const TermsOfServicesScreen({super.key});

  static const List<Map<String, String>> _sections = [
    {'title': 'tos_1_title', 'body': 'tos_1_body'},
    {'title': 'tos_2_title', 'body': 'tos_2_body'},
    {'title': 'tos_3_title', 'body': 'tos_3_body'},
    {'title': 'tos_4_title', 'body': 'tos_4_body'},
    {'title': 'tos_5_title', 'body': 'tos_5_body'},
    {'title': 'tos_6_title', 'body': 'tos_6_body'},
    {'title': 'tos_7_title', 'body': 'tos_7_body'},
    {'title': 'tos_8_title', 'body': 'tos_8_body'},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final scaffoldBg = isDark
        ? const Color(0xFF14161F)
        : const Color(0xFFF5F7FA);
    final appBarBg = isDark ? const Color(0xFF14161F) : Colors.white;
    final titleColor = isDark ? Colors.white : const Color(0xFF111827);
    final divider = isDark ? const Color(0xFF2C2F3E) : const Color(0xFFE5E7EB);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: appBarBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: titleColor,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'terms_title'.tr,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: titleColor,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 0.5, color: divider),
        ),
      ),
      body: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        itemCount: _sections.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final section = _sections[index];
          return _SectionCard(
            title: section['title']!.tr,
            body: section['body']!.tr,
            index: index + 1,
            isDark: isDark,
          );
        },
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final String body;
  final int index;
  final bool isDark;

  const _SectionCard({
    required this.title,
    required this.body,
    required this.index,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? const Color(0xFF1E2130) : Colors.white;
    final borderColor = isDark
        ? const Color(0xFF2C2F3E)
        : const Color(0xFFE5E7EB);
    final titleColor = isDark ? Colors.white : const Color(0xFF111827);
    final bodyColor = isDark
        ? const Color(0xFF8A94A6)
        : const Color(0xFF6B7280);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 0.5),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Number badge
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF246BFD).withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$index',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF246BFD),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  style: TextStyle(fontSize: 14, height: 1.7, color: bodyColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
