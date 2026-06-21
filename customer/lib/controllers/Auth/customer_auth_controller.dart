import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:http/http.dart' as http;

import 'package:thali_customer/modules/Auth/customer_register_model.dart';
import 'package:thali_customer/views/IntermediatePageAfterLogin/intermediate_page_after_login.dart';
import 'package:thali_customer/views/qrScanner/scan_qr_to_book_table.dart';

import '../../const/api_const.dart';
import '../../const/app_const.dart';
import '../../const/message_const.dart';
import '../../services/local_storage_services.dart';

import '../../views/Login/login_screen.dart';
import '../../views/Login/verify_user.dart';

class AuthController extends GetxController {
  // this is for the vendor sign up controller
  Future<void> registerUser({required CustomerRegisterModel userData}) async {
    SmartDialog.showLoading();
    try {
      final response = await http.post(
        Uri.parse(Api.REGISTER_USER),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(userData.toMap()),
      );
      printData(response.body);
      if (response.statusCode == 200) {
        showMesssage(message: "Check Your Mail For Otp");
        final data = jsonDecode(response.body);
        if (data['msg'] == "email is sent") {
          // Assuming cookies is a string containing the cookie header value
          var cookies = response.headers['set-cookie']!;
          // Split the cookie string into individual key-value pairs
          var cookieParts = cookies.split(';');
          // Initialize a map to store key-value pairs
          var cookieMap = <String, String>{};

          // Iterate through each key-value pair and store it in the map
          for (var part in cookieParts) {
            var keyValue = part.split('=');
            if (keyValue.length == 2) {
              cookieMap[keyValue[0].trim()] = keyValue[1].trim();
            }
          }

          // Extract the email_token from the cookie map
          var emailToken = cookieMap['email_token'];

          // Now you have the email_token extracted from the cookie
          if (kDebugMode) {
            print('Email Token: $emailToken');
          }
          Get.to(() => VerifyUserScreen(emailToken: emailToken!));
        }
      }
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }

  Future<void> verifyUser({
    required String email,
    required int otp,
    required String token,
  }) async {
    SmartDialog.showLoading();
    try {
      final response = await http.post(
        Uri.parse(Api.VERIFY_USER),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'email_token=$token',
        },
        body: jsonEncode({"email": email, "code": otp}),
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        showMesssage(message: data['msg']);
        Get.offAll(() => LoginScreen());
      }

      if (data['msg'] == "Request has been sent to admin") {
        SmartDialog.dismiss();
        Get.offAll(() => LoginScreen());
      }
      printData(response.body);
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  // this is for the user login
  Future<void> userLogin({
    required String email,
    required String password,
  }) async {
    SmartDialog.showLoading();
    try {
      final response = await http.post(
        Uri.parse(Api.LOGIN_USER),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"username_email": email, "password": password}),
      );
      final data = jsonDecode(response.body);

      if (data.containsKey('token')) {
        showMesssage(message: "email verified");

        LocalStorageServices().storeUserToken(token: data['token']);
        LocalStorageServices().saveLoginStatus(isLogin: true);
        SmartDialog.dismiss();

        // Get.to(() => const QrCodeScan());
        Get.offAll(() => RestaurantChoicePage());
      } else {
        showMesssage(message: data['msg']);
      }
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }
}
