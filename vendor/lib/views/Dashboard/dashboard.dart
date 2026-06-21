import 'package:flutter/material.dart';

import 'package:thali_vendor/views/Dashboard/pages/home_screen.dart';
import 'package:thali_vendor/views/Dashboard/pages/manage_profile.dart';
import 'package:thali_vendor/views/Dashboard/pages/orders_screen.dart';
import 'package:thali_vendor/views/reviews/display_reviews.dart';

import '../../const/app_const.dart';
import '../../widget/svg_icon.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int currentPageIndex = 0;
  bool isNotificationEnabled = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      primary: false,
      bottomNavigationBar: NavigationBar(
        elevation: 5,
        surfaceTintColor: const Color(0xffFFFFFF),
        backgroundColor: const Color(0xffFFFFFF),
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: Colors.transparent,
        selectedIndex: currentPageIndex,
        destinations: <Widget>[
          NavigationDestination(
            selectedIcon: selectedIcon("assets/icons/home.svg"),
            icon: CustomeIcon(
              iconPath: "assets/icons/home.svg",
              iconColor: ICON_COLOR,
            ),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: selectedIcon("assets/icons/compass.svg"),
            icon: CustomeIcon(
              iconPath: "assets/icons/compass.svg",
              iconColor: ICON_COLOR,
            ),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: selectedIcon("assets/icons/bell.svg"),
            icon: CustomeIcon(
              iconPath: "assets/icons/bell.svg",
              iconColor: ICON_COLOR,
            ),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: selectedIcon("assets/icons/settings.svg"),
            icon: CustomeIcon(
              iconPath: "assets/icons/settings.svg",
              iconColor: ICON_COLOR,
            ),
            label: "",
          ),
        ],
      ),
      body: <Widget>[
        const HomeScreen(),
        OrdersScreen(),
        const UserReviewPage(),
        const ManageProfile(),
      ][currentPageIndex],
    );
  }

  Widget selectedIcon(String iconPath) {
    return Container(
      width: 48,
      height: 48,
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: themeColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      child: CustomeIcon(iconPath: iconPath, iconColor: Colors.white),
    );
  }
}
