import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/application_screen/application_screen.dart';
import 'package:jobber_city_app/screens/bookmark_screen/bookmark_screen.dart';
import 'package:jobber_city_app/screens/home_screen/home_screen.dart';
import 'package:jobber_city_app/screens/message_screen/message_screen.dart';
import 'package:jobber_city_app/screens/profile/profile_screen.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  // ពណ៌ Background របស់ Navigation Bar
  static Color navBg(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  // ពណ៌បន្ទាត់គែមខាងលើ
  static Color navBorder(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFEBEDF5);
  // ពណ៌ Icon និងអក្សរដែលមិនទាន់ចុច
  static Color inactive(bool d) =>
      d ? const Color(0xFF757575) : AppColors.thirdColor;
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late PersistentTabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = PersistentTabController(initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែកមើល Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PersistentTabView(
      context,
      screens: _screens(),
      controller: _tabController,
      items: _navItems(isDark), // បញ្ជូន isDark ទៅកាន់ item
      // 🌟 កំណត់ពណ៌ Background របស់ Bottom Nav Bar
      backgroundColor: _Tok.navBg(isDark),

      // 🌟 បន្ថែមបន្ទាត់គែមខាងលើដើម្បីឱ្យវាមើលទៅដាច់ពី Body ពេល Dark Mode
      decoration: NavBarDecoration(
        border: Border(
          top: BorderSide(color: _Tok.navBorder(isDark), width: 0.5),
        ),
      ),

      navBarHeight: kBottomNavigationBarHeight + 6,
      padding: const EdgeInsets.only(top: 6, bottom: 6),
      navBarStyle: NavBarStyle.style6,
      stateManagement: true,
      handleAndroidBackButtonPress: true,
    );
  }

  List<Widget> _screens() => [
    _tab(initialRoute: AppRoutes.HomeScreen),
    _tab(initialRoute: AppRoutes.BookmarkScreen),
    _tab(initialRoute: AppRoutes.ApplicationScreen),
    _tab(initialRoute: AppRoutes.MessageScreen),
    _tab(initialRoute: AppRoutes.ProfileScreen),
  ];

  Widget _tab({required String initialRoute}) {
    return Navigator(
      initialRoute: initialRoute,
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.HomeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.BookmarkScreen:
        return MaterialPageRoute(builder: (_) => const BookmarkScreen());
      case AppRoutes.ApplicationScreen:
        return MaterialPageRoute(builder: (_) => const ApplicationScreen());
      case AppRoutes.MessageScreen:
        return MaterialPageRoute(builder: (_) => const MessageScreen());
      case AppRoutes.ProfileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SizedBox());
    }
  }

  // 🌟 ទទួលយក isDark មកប្រើប្រាស់
  List<PersistentBottomNavBarItem> _navItems(bool isDark) {
    return [
      _item(
        activeIcon: AssetIcon.homeFilled,
        inactiveIcon: AssetIcon.home,
        title: "Home",
        isDark: isDark,
      ),
      _item(
        activeIcon: AssetIcon.bookmarkFilled,
        inactiveIcon: AssetIcon.bookmark,
        title: "Bookmark",
        isDark: isDark,
      ),
      _item(
        activeIcon: AssetIcon.applicationFilled,
        inactiveIcon: AssetIcon.application,
        title: "Application",
        isDark: isDark,
      ),
      _item(
        activeIcon: AssetIcon.messageFilled,
        inactiveIcon: AssetIcon.message,
        title: "Message",
        isDark: isDark,
      ),
      _item(
        activeIcon: AssetIcon.profileFilled,
        inactiveIcon: AssetIcon.profile,
        title: "Profile",
        isDark: isDark,
      ),
    ];
  }

  PersistentBottomNavBarItem _item({
    required String activeIcon,
    required String inactiveIcon,
    required String title,
    required bool isDark, // 🌟 ទទួលយក isDark
  }) {
    return PersistentBottomNavBarItem(
      icon: Image.asset(activeIcon, color: AppColors.primaryColor),
      inactiveIcon: Image.asset(
        inactiveIcon,
        color: _Tok.inactive(isDark), // 🌟 ប្រើប្រាស់ពណ៌ Adaptive
        height: 22,
      ),
      title: title,
      textStyle: const TextStyle(fontSize: 12, height: 0.5),
      activeColorPrimary: AppColors.primaryColor,
      inactiveColorPrimary: _Tok.inactive(
        isDark,
      ), // 🌟 ប្រើប្រាស់ពណ៌ Adaptive សម្រាប់អក្សរ
    );
  }
}
