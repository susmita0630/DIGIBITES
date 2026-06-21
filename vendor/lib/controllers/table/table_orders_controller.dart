import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:thali_vendor/modules/orderModel/user_order_model.dart';

import '../../const/api_const.dart';
import '../../const/app_const.dart';
import '../../const/message_const.dart';

import '../../modules/menue/customer_menue_model.dart';
import '../../services/local_storage_services.dart';

class TableOrdersController extends GetxController {
  Future<List<CustomerOrderModel>> getTableOrders(
      {required int tableId}) async {
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse("${Api.VENDORS_ORDERS_DATA}?t_id=$tableId"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token'
        },
      );
      if (response.statusCode == 200) {
        final customerOrderModel = customerOrderModelFromJson(response.body);
        return customerOrderModel;
      }
      SmartDialog.dismiss();
      return [];
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
    return [];
  }

  Future<String> getTableOrdersFoodName(
      {required int menueId, String? type}) async {
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse("${Api.CREATE_MENUE}?id=$menueId"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token'
        },
      );
      if (response.statusCode == 200) {
        final foodMenueModel = foodMenueModelFromJson(response.body);

        String toReturn = "";
        if (type == "P") {
          toReturn = foodMenueModel.first.photo ?? "";
        } else if (type == "A") {
          toReturn = foodMenueModel.first.price;
        } else {
          toReturn = foodMenueModel.first.foodName;
        }

        return toReturn;
      }
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }

    return "";
  }

  // this is to update the table status of the order
  Future<void> updateOrderStatus(
      {required int tableId, required String status}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.patch(Uri.parse(Api.VENDORS_ORDERS_DATA),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'access_token=$token'
          },
          body: jsonEncode({
            "find": {"id": tableId},
            "set": {"served": status}
          }));

      if (response.statusCode == 200) {}
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }
}

class MeneuModelData {
  final String nameOfFood;
  final String urlOfImage;

  MeneuModelData({required this.nameOfFood, required this.urlOfImage});
}
