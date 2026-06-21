import 'package:flutter/material.dart';

import '../const/app_const.dart';
import 'text_widgets.dart';

// ignore: must_be_immutable
class CustomeButton extends StatelessWidget {
  String buttonTitle;
  final double? borderRadius;
  final Color? buttonColors;
  final Color? textColor;
  Function onTap;
  CustomeButton(
      {super.key,
      required this.buttonTitle,
      required this.onTap,
      this.borderRadius,
      this.buttonColors,
      this.textColor});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () {
          onTap();
        },
        style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                  borderRadius ?? 8.0), // Adjust the radius as needed
            ),
            backgroundColor: buttonColors ?? buttonColor,
            fixedSize: Size(MediaQuery.of(context).size.width, 48)),
        child: Center(
            child: buttonText(title: buttonTitle, textColor: textColor)));
  }
}
