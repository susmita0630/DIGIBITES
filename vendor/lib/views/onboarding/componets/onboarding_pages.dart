import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:introduction_screen/introduction_screen.dart';
import 'package:thali_vendor/services/local_storage_services.dart';

import '../../../widget/text_widgets.dart';
import '../../Login/login_screen.dart';

PageViewModel onBoardingPages(
    {required BuildContext context,
    required String title,
    required String description,
    required String imagePath,
    required String buttonTitle,
    required GlobalKey<IntroductionScreenState> scafKey}) {
  return PageViewModel(
    title: "",
    bodyWidget: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Back Button
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                scafKey.currentState!.previous();
              },
            ),
            // Skip Text Button
            TextButton(
              onPressed: () {
                Get.to(() => LoginScreen());
                LocalStorageServices().saveOnboarding();
              },
              child: mediumText(title: "Skip"),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        SvgPicture.asset(
          imagePath,
          height: MediaQuery.of(context).size.height * 0.3,
        ),
        const SizedBox(
          height: 40,
        ),
        largeText(title: title),
        const SizedBox(
          height: 20,
        ),
        SizedBox(
          width: 320,
          child: mediumText(title: description),
        ),
      ],
    ),
  );
}
