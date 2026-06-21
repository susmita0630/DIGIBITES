// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

ThemeData appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xffE2725B)),
  buttonTheme: const ButtonThemeData(buttonColor: Color(0xffE2725B)),
  useMaterial3: true,
);

const Color buttonColor = Color(0xffE2725B);
// ignore: constant_identifier_names
const Color GRAY_80 = Color(0xff333333);
// ignore: constant_identifier_names
const Color GRAY_50 = Color(0xff999999);
// ignore: constant_identifier_names
const Color ICON_COLOR = Color(0xff666666);

const Color themeColor = Color(0xffE2725B);
const Color cardColor = Color(0xFFF0F7EF);
const Color fafa = Color(0xFFFAFAFA);
const Color ffc532 = Color(0xffFFC532);
// ignore: constant_identifier_names
const Color E5E5E575 = Color(0xffe5e5e575);

var screenHeight = Get.height;
var screenWidth = Get.width;

EdgeInsets pagesPadding = const EdgeInsets.symmetric(
  horizontal: 20,
  vertical: 10,
);

void printData(String data) {
  if (kDebugMode) {
    print(data);
  }
}
