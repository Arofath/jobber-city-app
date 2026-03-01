// ── AppBar ────────────────────────────────────────────────────
import 'package:flutter/material.dart';

class BuildAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BuildAppBar({super.key});

  static const Color _bg = Colors.white;
  static const Color _ink = Color(0xFF1A1A1A);

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: _bg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 16,
          color: _ink,
        ),
      ),
      title: const Text(
        'Edit Profile',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _ink,
          letterSpacing: -0.2,
        ),
      ),
      centerTitle: true,
    );
  }
}
