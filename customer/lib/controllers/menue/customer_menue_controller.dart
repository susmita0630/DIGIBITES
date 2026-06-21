import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:http/http.dart' as http;

import '../../const/api_const.dart';
import '../../const/message_const.dart';
import '../../modules/menue/customer_menue_model.dart';
import '../../services/local_storage_services.dart';

class CustomerMenueController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getMenueData();
  }

  var menueData = <MenuModel>[].obs;
  var categoryModel = <MenuModel>[].obs;
  List<MenuModel> get menueDatas => menueData;

  Future<void> getMenueData() async {
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.get(
        Uri.parse(Api.DISPLAY_MENUE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
      );
      if (response.statusCode == 200) {
        final menuModel = menuModelFromJson(response.body);

        menueData.value = menuModel;
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  Future<void> getCategory() async {
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.get(
        Uri.parse(Api.CATEGORY),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
      );

      if (response.statusCode == 200) {
        final menuModel = menuModelFromJson(response.body);

        categoryModel.value = menuModel;
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  Future<List<MenuModel>> getFilteredMenueData({String? filterString}) async {
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.get(
        Uri.parse("${Api.DISPLAY_MENUE}?${filterString!}"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
      );
      if (response.statusCode == 200) {
        final menuModel = menuModelFromJson(response.body);
        return menuModel;
      }
      SmartDialog.dismiss();
      return [];
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
      return [];
    }
  }

  // this is for the front menue data
  Future<List<MenuModel>> getFilteredMenueDatawithOutLogin(
      {String? filterString}) async {
    try {
      final response = await http.get(
        Uri.parse("${Api.DISPLAY_MENUE_WITHOUT_LOGIN}?${filterString!}"),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final menuModel = menuModelFromJson(response.body);
        return menuModel;
      }
      SmartDialog.dismiss();
      return [];
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
      return [];
    }
  }
}
