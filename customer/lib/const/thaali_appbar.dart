import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:badges/badges.dart' as badges;
import 'package:thali_customer/views/Dashboard/pages/cart_page.dart';
import '../controllers/cart/cart_controller.dart';

AppBar thaaliCustomeAppBar({required String title}) => AppBar(
      leading: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          height: 30,
          width: 30,
          decoration: BoxDecoration(
              border: Border.all(color: E5E5E575),
              borderRadius: BorderRadius.circular(8)),
          child: Center(
            child: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: SvgPicture.asset(
                  "assets/icons/chevron-left.svg",
                  colorFilter:
                      const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                )),
          ),
        ),
      ),
      title: Text(title),
      actions: [
        Padding(
          padding: const EdgeInsets.only(
            right: 10.0,
          ),
          child: GetBuilder<CartController>(builder: (contrller) {
            return IconButton(
                onPressed: () {
                  Get.to(() => CartPage());
                },
                icon: badges.Badge(
                  badgeStyle: const badges.BadgeStyle(badgeColor: Colors.red),
                  badgeContent: Text(contrller.itemsCount.toString()),
                  child: Center(
                      child: SvgPicture.asset(
                          "$ICON_IMAGE_PATH/shopping-cart.svg")),
                ));
          }),
        )
      ],
    );
