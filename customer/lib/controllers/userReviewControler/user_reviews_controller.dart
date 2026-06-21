import 'dart:developer';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/api_const.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/message_const.dart';
import 'package:thali_customer/controllers/location/user_location_controller.dart';

import 'package:http/http.dart' as http;
import 'package:thali_customer/modules/userReviewModel/display_user_review_model.dart';
import 'package:thali_customer/services/local_storage_services.dart';
import 'package:thali_customer/views/Dashboard/dashboard.dart';

class UserReviewsController extends GetxController {
  final locationController = Get.put(GetUserLocationController());
  Stream<List<UserHotelReviewModel>> fetchApiData(
    String restaurentName,
  ) async* {
    try {
      final response = await http.get(
        Uri.parse("${Api.REVIEW}/?r_username=${restaurentName}"),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final userHotelReviewModel = userHotelReviewModelFromJson(
          response.body,
        );

        log(response.body);
        yield userHotelReviewModel;
      }
    } catch (e) {
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }

  Stream<List<UserHotelReviewModel>> fetchMyData(String restaurentName) async* {
    try {
      final response = await http.get(
        Uri.parse(
          "${Api.REVIEW}/?c_username=${Uri.encodeComponent(restaurentName)}",
        ),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final userHotelReviewModel = userHotelReviewModelFromJson(
          response.body,
        );
        yield userHotelReviewModel;
      }
    } catch (e) {
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }

  // thi s is to delete this review
  Future<void> deleteMyreview(String restaurentName) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();
      final response = await http.delete(
        Uri.parse("${Api.REVIEW}"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
        body: '{"r_username": "$restaurentName"}',
      );
      SmartDialog.dismiss();
      print(response.body);
      if (response.statusCode == 200) {
        Get.off(() => Dashboard());
      }
    } catch (e) {
      printData(e.toString());
      showMesssage(message: e.toString());
      SmartDialog.dismiss();
    }
  }
}
