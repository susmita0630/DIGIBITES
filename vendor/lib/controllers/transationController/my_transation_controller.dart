import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/message_const.dart';
import 'package:thali_vendor/modules/transationModel/my_tansation_model.dart';
import 'package:thali_vendor/services/local_storage_services.dart';
import 'package:http/http.dart' as http;

import '../../const/api_const.dart';

class MyTransationController extends GetxController {
  var totalData = 0.obs;
  var transationData = <Transaction>[].obs;
  Future<void> getTable(String todayDate) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.post(Uri.parse(Api.VENDOR_Trans),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'access_token=$token'
          },
          body: jsonEncode({"nowdate": todayDate}));

      final data = jsonDecode(response.body);
      totalData.value = data['total'];
      transationData.value = parseTransactions(data['food_category_quantity']);

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }

  List<Transaction> parseTransactions(Map<String, dynamic> responseBody) {
    List<Transaction> transactions = [];
    responseBody.forEach((key, value) {
      transactions.add(Transaction(foodItem: key, quantity: value));
    });
    return transactions;
  }
}
