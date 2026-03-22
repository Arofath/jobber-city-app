import 'package:flutter/material.dart';

class BuildCard extends StatelessWidget {
  final List<Widget> children;
  const BuildCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែកមើលថាតើកំពុងប្រើ Dark Mode ឬអត់
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // ប្តូរពណ៌ Background ទៅតាម Theme
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        // បន្ថែមគែមតិចៗពេល Dark Mode ឱ្យ Card មើលទៅដាច់ពីផ្ទៃខាងក្រោយ
        border: Border.all(
          color: isDark ? const Color(0xFF383838) : Colors.transparent,
          width: 0.75,
        ),
        boxShadow: [
          BoxShadow(
            // ដំឡើង Opacity ស្រមោលបន្តិចពេល Dark Mode ដើម្បីឱ្យវានៅតែមានជម្រៅ
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.07),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
