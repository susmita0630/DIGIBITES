import 'package:flutter/material.dart';
import 'package:thali_customer/widget/svg_icon.dart';

import '../const/app_const.dart';

class CustomeIconButton extends StatelessWidget {
  const CustomeIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(8.0), // Adjust the radius as needed
            ),
            backgroundColor: const Color(0xffE6E6E6),
            fixedSize: Size(MediaQuery.of(context).size.width, 56)),
        onPressed: () {},
        icon: CustomeIcon(
          iconPath: "assets/icons/bell-off.svg",
          iconColor: ICON_COLOR,
        ),
        label: const Text(
          'Login with Google',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ));
  }
}
