import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/controllers/cart/cart_controller.dart';
import 'package:thali_customer/views/Dashboard/pages/cart_page.dart';
import 'package:thali_customer/views/Dashboard/pages/home_page.dart';
import 'package:thali_customer/views/Dashboard/pages/order_history.dart';
import 'package:thali_customer/views/Dashboard/pages/profile_page.dart';
import 'package:thali_customer/views/Dashboard/pages/search_page.dart';
import 'package:badges/badges.dart' as badges;

class Dashboard extends StatelessWidget {
  Dashboard({super.key});

  final cartController = Get.put(CartController());
  final PersistentTabController controller = PersistentTabController(
    initialIndex: 0,
  );

  List<PersistentTabConfig> _tabs() {
    return [
      PersistentTabConfig(
        screen: ThaliHomePage(),
        item: ItemConfig(
          icon: SvgPicture.asset("$ICON_IMAGE_PATH/home.svg"),
          title: "Home",
          activeForegroundColor: ffc532,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
      PersistentTabConfig(
        screen: const ItemSearchPage(),
        item: ItemConfig(
          icon: SvgPicture.asset("$ICON_IMAGE_PATH/search.svg"),
          title: "Search",
          activeForegroundColor: ffc532,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
      PersistentTabConfig(
        screen: CartPage(),
        item: ItemConfig(
          icon: GetBuilder<CartController>(
            builder: (ctr) {
              return badges.Badge(
                badgeStyle: const badges.BadgeStyle(badgeColor: Colors.white),
                badgeContent: Text(cartController.itemsCount.toString()),
                child: SvgPicture.asset("$ICON_IMAGE_PATH/shopping-cart.svg"),
              );
            },
          ),
          title: "Cart",
          activeForegroundColor: ffc532,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
      PersistentTabConfig(
        screen: OrderHistoryPage(),
        item: ItemConfig(
          icon: SvgPicture.asset("$ICON_IMAGE_PATH/statement.svg"),
          title: "History",
          activeForegroundColor: ffc532,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
      PersistentTabConfig(
        screen: const MyProfile(),
        item: ItemConfig(
          icon: SvgPicture.asset("$ICON_IMAGE_PATH/user.svg"),
          title: "Profile",
          activeForegroundColor: ffc532,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PersistentTabView(
        controller: controller,
        tabs: _tabs(),
        navBarBuilder: (navBarConfig) =>
            Style1BottomNavBar(navBarConfig: navBarConfig),
      ),
    );
  }
}
