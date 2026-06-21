import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class CustomeIcon extends StatelessWidget {
  String iconPath;
  Color iconColor;
  CustomeIcon({super.key, required this.iconPath, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(iconPath,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn));
  }
}
