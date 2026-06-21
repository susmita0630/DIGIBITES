import 'dart:convert';
import 'dart:developer';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/app_const.dart';

import 'package:thali_customer/modules/profileModel/user_profile_model.dart';
import 'package:thali_customer/services/local_storage_services.dart';
import 'package:http/http.dart' as http;

import '../../const/api_const.dart';
import '../../const/message_const.dart';

class UserDataController extends GetxController {
  var hotelName = "".obs;

  var userProfileData = <UserProfileModel>[].obs;
  void getUserData() async {
    final data = await LocalStorageServices().getUserLoginData();
    final response = jsonDecode(data);
    hotelName.value = response['username'];
  }

  Future<void> getUserProfileData() async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.get(
        Uri.parse(Api.USER_PROFILE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
      );

      if (response.statusCode == 200) {
        final userProfileModel = userProfileModelFromJson(response.body);

        userProfileData.value = userProfileModel;
        log(userProfileData.length.toString());
      }
      log(response.body.toString());

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  // this is for the update profile photo
  Future<void> updateCustomeProfilePhoto({
    required String photoToChange,
    required String photToReplace,
  }) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.patch(
        Uri.parse(Api.UPDATE_USER_PROFILE_PHOTO),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
        body: jsonEncode({
          "find": {"photo": photoToChange},
          "set": {"photo": photToReplace},
        }),
      );

      if (response.statusCode == 200) {
        printData(response.body);
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  // this is for adding the user profile
  Future<void> addUserProfile({
    required List<String> photoToChange,
    required String phoneNumber,
    required String about,
  }) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      await http.post(
        Uri.parse(Api.USER_PROFILE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
        body: jsonEncode({
          "photo": photoToChange.toList(),
          "longitude": 32,
          "latitude": 32,
          "phone_number": phoneNumber,
          "about": about,
        }),
      );

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  Future<void> updateUserOtherProfile({
    required String phoneNumber,
    required String about,
  }) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.patch(
        Uri.parse(Api.USER_PROFILE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
        body: jsonEncode({
          "set": {"phone_number": phoneNumber, "about": about},
        }),
      );

      if (response.statusCode == 200) {
        showMesssage(message: "Sucessfully Updated");
        getUserProfileData();
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }
}
