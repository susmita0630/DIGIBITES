import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:thali_customer/const/api_const.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/message_const.dart';
import 'package:thali_customer/controllers/cart/cart_controller.dart';
import 'package:thali_customer/controllers/userController/user_controller.dart';
import 'package:thali_customer/modules/orders/place_order_model.dart';
import 'package:thali_customer/services/local_storage_services.dart';
import 'package:thali_customer/views/Dashboard/dashboard.dart';
import 'package:thali_customer/views/DetailsPage/orders_placed_sucessfully.dart';
import 'package:thali_customer/views/Billing/billing_page.dart';

class OrderController extends GetxController {
  final cartController = Get.put(CartController());
  var totalAmount = 0.0.obs;
  var billOrders = "".obs;
  var totalBillAmount = 0.0.obs;
  var rUsername = "".obs;
  Future<void> placeOrders({required List<PlaceOrderModel> ordersData}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.post(Uri.parse(Api.ORDERS),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'access_token=$getAccessToken;book_token=$token',
          },
          body: json.encode(ordersData.toList()));
      if (response.statusCode == 200) {
        totalAmount.value = cartController.totalAmount;
        Get.off(() => OrderPlacedSucessfullyPage(
              amount: totalAmount.value.toInt(),
            ));
        cartController.clear();
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  Future<void> payBill({required int amount}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.post(Uri.parse(Api.PAYMENT),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'access_token=$getAccessToken;book_token=$token',
          },
          body: json.encode({"amount": amount}));
      if (response.statusCode == 200) {
        printData(response.body);
        Get.off(() => BillingPage());
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

// this is for getting the bill
  Future<void> getBill() async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.get(
        Uri.parse(Api.BILL),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$getAccessToken;book_token=$token',
        },
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        billOrders.value = data['orders'];
        totalBillAmount.value = double.parse(data['total'].toString());
        rUsername.value = data['r_username'] ?? "";
      }

      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  // this is for the review submit page
  Future<void> submitReviews(
      {required double rating, required String review}) async {
    SmartDialog.showLoading();
    final userController = Get.put(UserDataController());
    try {
      final token = await LocalStorageServices().getBookToken();
      final getAccessToken = await LocalStorageServices().getUserToken();

      final response = await http.post(Uri.parse(Api.REVIEW),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'access_token=$getAccessToken;book_token=$token',
          },
          body: json.encode({
            "r_username": rUsername.value,
            "review": review,
            "rating": rating
          }));

      Get.offAll(() => Dashboard());

      SmartDialog.dismiss();
    } catch (e) {
      printData(e.toString());
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }
}
