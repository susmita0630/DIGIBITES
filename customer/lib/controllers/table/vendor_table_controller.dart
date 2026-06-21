import 'dart:developer';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../const/api_const.dart';
import '../../const/app_const.dart';
import '../../const/message_const.dart';

import '../../modules/table/vendor_table_model.dart';
import '../../services/local_storage_services.dart';

class VendorTableController extends GetxController {
  var isLoading = false.obs;
  final RxList<FoodTableModel> _foodTableData = RxList<FoodTableModel>([]);

  // Getter to access the list
  RxList<FoodTableModel> get foodTableData => _foodTableData;

  // Future<void> createTable({required FoodTableModel foodTableModel}) async {
  //   SmartDialog.showLoading();
  //   try {
  //     final token = await LocalStorageServices().getUserToken();
  //     final response = await http.post(
  //       Uri.parse(Api.VENDOR_TABLE),
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Cookie': 'access_token=$token',
  //       },
  //       body: jsonEncode(foodTableModel.toJson()),
  //     );
  //     // final data = jsonDecode(response.body);
  //     printData(response.body);
  //     SmartDialog.dismiss();
  //     Get.to(() => const Dashboard());
  //   } catch (e) {
  //     SmartDialog.dismiss();
  //     showMesssage(message: e.toString());
  //   }
  // }

  Future<List<FoodTableModel>?> getTable(String restaurentName) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse("${Api.VENDOR_TABLE}/?r_username=$restaurentName"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
      );

      log(response.body);

      final data = foodTableModelsFromJson(response.body);
      _foodTableData.value = data;
      isLoading(true);
      SmartDialog.dismiss();
      return data;
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
    return null;
  }
}
