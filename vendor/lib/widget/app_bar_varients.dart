import 'package:flutter/material.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/text_style_const.dart';

import 'text_widgets.dart';

AppBar noBackGroundAppBar({required String title}) {
  return AppBar(
    title: largeText(title: title),
    centerTitle: true,
    backgroundColor: Colors.transparent,
    elevation: 0,
  );
}

// this is for the user with the green background
AppBar appWithBackground({required String title}) {
  return AppBar(
    iconTheme: const IconThemeData(color: Colors.white),
    title: Text(
      title,
      style: ThalliTextStyle.monserrateW800
          .copyWith(fontSize: 18, color: Colors.white),
    ),
    centerTitle: true,
    backgroundColor: themeColor,
    elevation: 0,
  );
}
