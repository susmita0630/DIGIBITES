import 'package:flutter/material.dart';
import 'package:thali_customer/widget/svg_icon.dart';

// ignore: must_be_immutable
class TextButtonWithIcon extends StatelessWidget {
  String title;
  String iconPath;
  Color color;
  Function onTap;
  TextButtonWithIcon(
      {super.key,
      required this.title,
      required this.iconPath,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
        onPressed: () {
          // do somethings
          onTap();
        },
        icon: CustomeIcon(iconPath: iconPath, iconColor: color),
        label: Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ));
  }
}
