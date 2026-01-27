import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/application_screen/application_screen.dart';
import 'package:jobber_city_app/screens/bookmark_screen/bookmark_screen.dart';
import 'package:jobber_city_app/screens/home_screen/home_screen.dart';
import 'package:jobber_city_app/screens/message_screen/message_screen.dart';
import 'package:jobber_city_app/screens/profile_screen/profile_screen.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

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
    return PersistentTabView(
      context,
      screens: _screens(),
      controller: _tabController,
      items: _navItems(),
      navBarHeight: kBottomNavigationBarHeight + 6,
      padding: EdgeInsets.only(top: 6, bottom: 6),
      navBarStyle: NavBarStyle.style6,
      stateManagement: true,
      handleAndroidBackButtonPress: true,
    );
  }

  List<Widget> _screens() => [
    _tab(initialRoute: AppRoutes.HomeScren),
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
      case AppRoutes.HomeScren:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      case AppRoutes.BookmarkScreen:
        return MaterialPageRoute(builder: (_) => BookmarkScreen());

      case AppRoutes.ApplicationScreen:
        return MaterialPageRoute(builder: (_) => ApplicationScreen());

      case AppRoutes.MessageScreen:
        return MaterialPageRoute(builder: (_) => MessageScreen());

      case AppRoutes.ProfileScreen:
        return MaterialPageRoute(builder: (_) => ProfileScreen());

      default:
        return MaterialPageRoute(builder: (_) => const SizedBox());
    }
  }

  List<PersistentBottomNavBarItem> _navItems() {
    return [
      _item(
        activeIcon: AssetIcon.homeFilled,
        inactiveIcon: AssetIcon.home,
        title: "Home",
      ),
      _item(
        activeIcon: AssetIcon.bookmarkFilled,
        inactiveIcon: AssetIcon.bookmark,
        title: "Bookmark",
      ),
      _item(
        activeIcon: AssetIcon.applicationFilled,
        inactiveIcon: AssetIcon.application,
        title: "Application",
      ),
      _item(
        activeIcon: AssetIcon.messageFilled,
        inactiveIcon: AssetIcon.message,
        title: "Message",
      ),
      _item(
        activeIcon: AssetIcon.profileFilled,
        inactiveIcon: AssetIcon.profile,
        title: "Profile",
      ),
    ];
  }

  PersistentBottomNavBarItem _item({
    required String activeIcon,
    required String inactiveIcon,
    required String title,
  }) {
    return PersistentBottomNavBarItem(
      icon: Image.asset(
        activeIcon,
        color: AppColors.primaryColor, // 👈 control icon size
      ),
      inactiveIcon: Image.asset(
        inactiveIcon,
        color: AppColors.thirdColor,
        height: 22,
      ),
      title: title,
      textStyle: const TextStyle(
        fontSize: 12, // 👈 smaller text = closer
        height: 0.5, // 👈 control distance between icon and text
      ),
      activeColorPrimary: AppColors.primaryColor,
      inactiveColorPrimary: AppColors.thirdColor,
    );
  }
}
