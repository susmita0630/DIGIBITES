import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:introduction_screen/introduction_screen.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/views/Login/login_screen.dart';

import '../../services/local_storage_services.dart';
import 'componets/onboarding_pages.dart';

class OnBoardingScreen extends StatelessWidget {
  OnBoardingScreen({super.key});
  final _introKey = GlobalKey<IntroductionScreenState>();
  final String imagePath = "assets/images/";
  @override
  Widget build(BuildContext context) {
    List<PageViewModel> pages = [
      onBoardingPages(
          context: context,
          title: "Welcome to Thali",
          description: "“Effortless Dining, Right at Your Fingertips.”",
          imagePath: "${imagePath}onboarding_1.svg",
          scafKey: _introKey,
          buttonTitle: 'Continue'),
      onBoardingPages(
          context: context,
          title: "Savoring Moments Together",
          description:
              "“Discover the magic of togetherness at Th, where every meal is a celebration. Join us for a feast of delightful flavors and unforgettable memories”",
          imagePath: "${imagePath}onboarding_2.svg",
          scafKey: _introKey,
          buttonTitle: 'Continue'),
      onBoardingPages(
          context: context,
          title: "Effortless Experience",
          description:
              "“Embark on a dining journey where technology meets culinary excellence. Witness the simplicity of ordering at Thaali as demonstrated by our innovative QR code scanning.”",
          imagePath: "${imagePath}onboarding_3.svg",
          scafKey: _introKey,
          buttonTitle: 'Let’s begin'),
    ];
    return IntroductionScreen(
      key: _introKey,
      pages: pages,
      showSkipButton: true,
      showNextButton: false,
      skip: const Text(""),
      done: const Text(
        "Done",
        style: TextStyle(color: Colors.purple),
      ),
      onDone: () {
        LocalStorageServices().saveOnboarding();
        Get.to(() => LoginScreen());
      },
      dotsDecorator: DotsDecorator(
        size: const Size.square(10.0),
        activeSize: const Size(20.0, 8.0),
        activeColor: buttonColor,
        color: Colors.black26,
        spacing: const EdgeInsets.symmetric(horizontal: 3.0),
        activeShape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
      ),
    );
  }
}
