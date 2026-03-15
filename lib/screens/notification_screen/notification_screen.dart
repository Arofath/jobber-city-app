// lib/screens/notification_screen.dart

import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

// ── Data Model ─────────────────────────────────────────────────
class _NotifItem {
  final String title;
  final String message;
  final String date;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final bool isNew;

  const _NotifItem({
    required this.title,
    required this.message,
    required this.date,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    this.isNew = false,
  });
}

const _generalNotifications = [
  _NotifItem(
    title: 'Security Updates!',
    message:
        'Now Jobee has a Two-Factor Authentication. Try it now to make your account more secure.',
    date: '20 Feb, 2026  |  20:49 PM',
    icon: Icons.verified_user_rounded,
    iconBg: Color(0xFFEEF2FF),
    iconColor: Color(0xFF2E5BFF),
    isNew: true,
  ),
  _NotifItem(
    title: 'Password Updated',
    message:
        'You have updated your password. Contact the Help Center if you feel you are not doing it.',
    date: '19 Feb, 2026  |  18:35 PM',
    icon: Icons.lock_rounded,
    iconBg: Color(0xFFEEF2FF),
    iconColor: Color(0xFF2E5BFF),
    isNew: true,
  ),
  _NotifItem(
    title: 'Jobee Has Updates!',
    message:
        'You can now make multiple apply jobs at once. You can also cancel your applications.',
    date: '14 Feb, 2026  |  10:52 AM',
    icon: Icons.system_update_rounded,
    iconBg: Color(0xFFFFF8E1),
    iconColor: Color(0xFFFFA000),
  ),
  _NotifItem(
    title: 'New Updates Available!',
    message:
        'Update Jobee now to get access to the latest features and ease of applying for jobs.',
    date: '12 Feb, 2026  |  15:38 PM',
    icon: Icons.download_rounded,
    iconBg: Color(0xFFFFEBEE),
    iconColor: Color(0xFFE53935),
  ),
  _NotifItem(
    title: 'Account Setup Successful!',
    message:
        'Your account creation is successful, you can now apply jobs with our services.',
    date: '12 Feb, 2026  |  14:27 PM',
    icon: Icons.person_rounded,
    iconBg: Color(0xFFE8F5E9),
    iconColor: Color(0xFF43A047),
  ),
];

// ═══════════════════════════════════════════════════════════════
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,

        title: const Text(
          'Notification',
          style: TextStyle(
            color: Color(0xFF0F0F0F),
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        centerTitle: false,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFDDDDDD), width: 1.5),
            ),
            child: const Icon(
              Icons.more_horiz_rounded,
              size: 18,
              color: Color(0xFF0F0F0F),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: TabBar(
            controller: _tabController,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            labelColor: AppColors.primaryColor,
            unselectedLabelColor: const Color(0xFF9E9E9E),
            indicatorColor: AppColors.primaryColor,
            indicatorWeight: 2.5,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: const Color(0xFFEEEEEE),
            labelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
            tabs: const [
              Tab(text: 'General'),
              Tab(text: 'Application'),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_GeneralTab(), _buildEmptyState()],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AssetIcon.placeholder, height: 240, width: 240),
          const SizedBox(height: 20),
          const Text(
            'No Notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F0F0F),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "You don't have any notifications at this time",
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}

// ── General Tab ────────────────────────────────────────────────
class _GeneralTab extends StatefulWidget {
  @override
  State<_GeneralTab> createState() => _GeneralTabState();
}

class _GeneralTabState extends State<_GeneralTab> {
  final Set<int> _expanded = {};
  final Set<int> _read = {};

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      physics: const BouncingScrollPhysics(),
      itemCount: _generalNotifications.length,
      separatorBuilder: (_, __) => const SizedBox(height: 2),
      itemBuilder: (context, i) {
        final item = _generalNotifications[i];
        final isExpanded = _expanded.contains(i);
        final isRead = _read.contains(i);

        return _NotifCard(
          item: item,
          isExpanded: isExpanded,
          isRead: isRead,
          onTap: () => setState(() {
            if (isExpanded) {
              _expanded.remove(i);
            } else {
              _expanded.add(i);
              _read.add(i);
            }
          }),
        );
      },
    );
  }
}

// ── Notification Card ──────────────────────────────────────────
class _NotifCard extends StatelessWidget {
  final _NotifItem item;
  final bool isExpanded;
  final bool isRead;
  final VoidCallback onTap;

  const _NotifCard({
    required this.item,
    required this.isExpanded,
    required this.isRead,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final showNew = item.isNew && !isRead;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isExpanded
                ? const Color(0xFF2E5BFF).withOpacity(0.2)
                : const Color(0xFFEEEEEE),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isExpanded ? 0.07 : 0.04),
              blurRadius: isExpanded ? 16 : 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header row ──────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: item.iconBg,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(item.icon, color: item.iconColor, size: 22),
                  ),
                  const SizedBox(width: 12),
                  // Title + date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F0F0F),
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                            if (showNew) ...[
                              const SizedBox(width: 8),
                              _NewBadge(),
                            ],
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.date,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFFAAAAAA),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  // Chevron
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: isExpanded
                          ? const Color(0xFF2E5BFF)
                          : const Color(0xFFCCCCCC),
                    ),
                  ),
                ],
              ),
            ),

            // ── Expanded message ─────────────────────────
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity),
              secondChild: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 1,
                      color: const Color(0xFFF0F0F0),
                      margin: const EdgeInsets.only(bottom: 12),
                    ),
                    Text(
                      item.message,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF555555),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              crossFadeState: isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 260),
            ),

            // ── Collapsed preview ─────────────────────────
            if (!isExpanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 13),
                child: Text(
                  item.message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFFAAAAAA),
                    height: 1.4,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── New Badge ──────────────────────────────────────────────────
class _NewBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFF2E5BFF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'New',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
