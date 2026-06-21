import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:thali_vendor/views/Dashboard/dashboard.dart';
import '../../const/api_const.dart';
import '../../const/app_const.dart';
import '../../const/message_const.dart';
import '../../modules/menue/vendor_add_menue.dart';
import '../../services/local_storage_services.dart';

class VendorMenueController extends GetxController {
  final RxList<MenuModel> _menuItems = RxList<MenuModel>([]);

  // Getter to access the list
  RxList<MenuModel> get menuItems => _menuItems;
  var isMeneuLoaded = false.obs;
  @override
  void onInit() {
    super.onInit();
    getMenueItems();
  }

  Future<void> createMenue({required MenuModel menuModel}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.post(
        Uri.parse(Api.CREATE_MENUE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
        body: jsonEncode(menuModel.toJson()),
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

  Future<void> getMenueItems() async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse("${Api.CREATE_MENUE}?limit=500"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
      );
      final data = menuModelsFromJson(response.body);
      menuItems.value = data;
      isMeneuLoaded.value = true;
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }

  // this is to delete the menue items
  Future<void> deleteMenueItems({required int menueId}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.delete(
        Uri.parse("${Api.CREATE_MENUE}?id=$menueId"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
        body: jsonEncode({"id": menueId}),
      );
      printData(response.body);
      if (response.statusCode == 200) {
        showMesssage(message: "Menue item deleted successfully");
      }
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }

  Future<void> updateMenueItems({
    required int menueId,
    required Map<String, dynamic> updateData,
  }) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.patch(
        Uri.parse(Api.CREATE_MENUE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
        body: jsonEncode({
          "find": {"id": menueId},
          "set": updateData,
        }),
      );
      printData(response.body);
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }
}
