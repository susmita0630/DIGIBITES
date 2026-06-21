import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_navigation/get_navigation.dart';

import 'package:thali_customer/views/Dashboard/dashboard.dart';
import 'package:thali_customer/views/IntermediatePageAfterLogin/intermediate_page_after_login.dart';

import 'services/local_storage_services.dart';
import 'views/Login/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool isOnboardingCompleted = await LocalStorageServices().getLoginStatus();
  runApp(
    GetMaterialApp(
      home: isOnboardingCompleted ? RestaurantChoicePage() : LoginScreen(),

      supportedLocales: const [Locale('en', 'US'), Locale('ne', 'NP')],

      debugShowCheckedModeBanner: false,
      title: "DigiBites",
      navigatorObservers: [FlutterSmartDialog.observer],
      // here
      builder: FlutterSmartDialog.init(),
    ),
  );
}
