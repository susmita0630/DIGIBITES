import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';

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
    );
