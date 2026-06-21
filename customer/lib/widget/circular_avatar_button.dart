import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thali_customer/const/app_const.dart';

class CircularAvatarIcon extends StatelessWidget {
  const CircularAvatarIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: CircleAvatar(
        backgroundColor: const Color(0xffEAEAEA),
        radius: 15,
        child: Center(
            child: SvgPicture.asset("$ICON_IMAGE_PATH/chevron-right.svg")),
      ),
    );
  }
}
