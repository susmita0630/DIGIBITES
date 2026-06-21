import 'package:flutter/material.dart';

import '../const/app_const.dart';
import 'text_widgets.dart';

// ignore: must_be_immutable
class CustomeButton extends StatelessWidget {
  String buttonTitle;
  Function onTap;
  CustomeButton({super.key, required this.buttonTitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () {
          onTap();
        },
        style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(8.0), // Adjust the radius as needed
            ),
            backgroundColor: buttonColor,
            fixedSize: Size(MediaQuery.of(context).size.width, 48)),
        child: Center(
            child: buttonText(
          title: buttonTitle,
        )));
  }
}
