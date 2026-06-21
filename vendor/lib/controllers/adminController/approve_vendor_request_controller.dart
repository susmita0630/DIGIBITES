import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/api_const.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/message_const.dart';
import 'package:thali_vendor/modules/AdminModel/approve_vendor_request_model.dart';
import 'package:thali_vendor/services/local_storage_services.dart';
import 'package:http/http.dart' as http;

class AdminController extends GetxController {
  var requestData = <AdminApproveRequestModel>[].obs;
  Future<void> getVendorRequest() async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse(Api.ADMIN_APPROVE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token'
        },
      );
      if (response.statusCode == 200) {
        final adminApproveRequestData =
            adminApproveRequestModelFromJson(response.body);
        requestData.value = adminApproveRequestData;
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  // this is to accepte the user request data
  Future<void> acceptRequest({required String userName}) async {
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.post(Uri.parse(Api.ADMIN_APPROVE),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'access_token=$token'
          },
          body: jsonEncode({
            "username": userName,
            "role": "vendor",
            "verified": "verified"
          }));
      if (response.statusCode == 200) {
        printData(response.body);
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }
}
