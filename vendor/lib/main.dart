import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:thali_vendor/services/local_storage_services.dart';
import 'package:thali_vendor/views/Dashboard/dashboard.dart';
import 'views/Login/login_screen.dart';
import 'views/onboarding/on_boarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool isOnboardingCompleted =
  
      await LocalStorageServices().getOnboardingStauts();
  bool isLogin = await LocalStorageServices().getLoginStatus();
  runApp(GetMaterialApp(
    home: isOnboardingCompleted
        ? isLogin
            ? const Dashboard()
            : LoginScreen()
        : OnBoardingScreen(),
    debugShowCheckedModeBanner: false,
    title: "DigiBites Vendor",
    navigatorObservers: [FlutterSmartDialog.observer],
    // here
    builder: FlutterSmartDialog.init(),
  ));
}
