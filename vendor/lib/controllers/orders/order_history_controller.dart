import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:http/http.dart' as http;
import 'package:thali_vendor/const/api_const.dart';
import 'package:thali_vendor/const/message_const.dart';
import 'package:thali_vendor/modules/orderModel/order_history_model.dart';
import 'package:thali_vendor/services/local_storage_services.dart';

class OrderHistoryController extends GetxController {
  var orderHistoryModelData = <OrderHistoryModel>[].obs;
  Future<void> getOrderHistoryData() async {
    try {
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.get(
        Uri.parse(Api.PAYMENT),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken',
        },
      );
      if (response.statusCode == 200) {
        final orderHistoryModel = orderHistoryModelFromJson(response.body);
        orderHistoryModelData.value = orderHistoryModel;
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }
}
