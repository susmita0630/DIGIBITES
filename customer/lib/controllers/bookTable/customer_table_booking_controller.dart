import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:thali_customer/const/api_const.dart';

import 'package:thali_customer/services/local_storage_services.dart';
import 'package:thali_customer/views/Dashboard/dashboard.dart';

import '../../const/message_const.dart';

class CustomerTableBookingController extends GetxController {
  Future<void> bookTable({required String qrcode}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();

      final response = await http.post(
        Uri.parse(Api.BOOK_TABLE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
        body: jsonEncode({"qr_code": qrcode}),
      );
      final data = jsonDecode(response.body);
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
      var booktoken = cookieMap['book_token'];

      if (data.containsKey('msg')) {
        if (data['msg'] == "table is booked") {
          // if (await Vibration.hasVibrator() == true) {
          //   Vibration.vibrate(duration: 1000);
          // }
          LocalStorageServices().storeBookToken(token: booktoken!);
          LocalStorageServices().saveLoginStatus(isLogin: true);
          final userData = data['data'];
          LocalStorageServices().storeUserLoginData(
            userData: jsonEncode(userData),
          );
          Get.offAll(() => Dashboard());
        } else if (data['msg'] == "booking session is renewed") {
          // if (await Vibration.hasVibrator() == true) {
          //   Vibration.vibrate(duration: 10);
          // }
          LocalStorageServices().storeBookToken(token: booktoken!);
          LocalStorageServices().saveLoginStatus(isLogin: true);
          final userData = data['data'];
          LocalStorageServices().storeUserLoginData(
            userData: jsonEncode(userData),
          );
          Get.offAll(() => Dashboard());
        }
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }
}
