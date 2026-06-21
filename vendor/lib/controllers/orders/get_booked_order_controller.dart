import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:thali_vendor/modules/table/vendor_table_model.dart';
import 'package:thali_vendor/views/Dashboard/dashboard.dart';
import '../../const/api_const.dart';
import '../../const/app_const.dart';
import '../../const/message_const.dart';

import '../../services/local_storage_services.dart';

class VendorOrdersDetails extends GetxController {
  final RxList<FoodTableModel> _foodTableData = RxList<FoodTableModel>([]);

  // Getter to access the list
  RxList<FoodTableModel> get foodTableData => _foodTableData;

  @override
  void onInit() {
    super.onInit();
    getTable();
  }

  Future<void> createTable({required FoodTableModel foodTableModel}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.post(
        Uri.parse(Api.VENDOR_TABLE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token'
        },
        body: jsonEncode(foodTableModel.toJson()),
      );
      // final data = jsonDecode(response.body);
      printData(response.body);
      SmartDialog.dismiss();
      Get.to(() => const Dashboard());
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  Future<void> getTable() async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse(Api.VENDOR_TABLE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token'
        },
      );
      printData(response.body);
      final data = foodTableModelsFromJson(response.body);
      _foodTableData.value = data;
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }
}
