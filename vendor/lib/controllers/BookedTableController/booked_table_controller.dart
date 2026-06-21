import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/support_data.dart';
import 'package:thali_vendor/modules/BookedTable/booked_table_model.dart';

import 'package:thali_vendor/views/Dashboard/dashboard.dart';
import '../../const/api_const.dart';

import '../../const/message_const.dart';

import '../../services/local_storage_services.dart';

class BookedTableController extends GetxController {
  var bookedData = <BookedTableModel>[].obs;
  // final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  //     FlutterLocalNotificationsPlugin();

  @override
  void onInit() {
    super.onInit();
    // initializeNotifications();
    getTableData();

    // Track previously encountered IDs to identify new data
    final previousIds = <int>[];
    ever(bookedData, (List<BookedTableModel> newData) {
      if (newData.any((item) => !previousIds.contains(item.id))) {
        // showNotification('Data Updated', 'New booked tables have been added.');
        previousIds.addAll(newData.map((item) => item.id));
      }
    });
  }

  // void initializeNotifications() async {
  //   // initialise the plugin. app_icon needs to be added as a drawable resource to the Android head project
  //   const AndroidInitializationSettings initializationSettingsAndroid =
  //       AndroidInitializationSettings('@mipmap/ic_launcher');

  //   InitializationSettings initializationSettings =
  //       const InitializationSettings(
  //     android: initializationSettingsAndroid,
  //   );
  //   await flutterLocalNotificationsPlugin.initialize(
  //     initializationSettings,
  //   );
  // }

  // void showNotification(String title, String body) async {
  //   const AndroidNotificationDetails androidPlatformChannelSpecifics =
  //       AndroidNotificationDetails(
  //     'your_channel_id', // Change according to your needs
  //     'your_channel_name', // Change according to your needs
  //     // Change according to your needs
  //     importance: Importance.max,
  //     priority: Priority.high,
  //   );
  //   const NotificationDetails platformChannelSpecifics =
  //       NotificationDetails(android: androidPlatformChannelSpecifics);
  //   await flutterLocalNotificationsPlugin.show(
  //     0,
  //     title,
  //     body,
  //     platformChannelSpecifics,
  //     payload: 'new_notification',
  //   );
  // }

  Future<void> getTableData() async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse(Api.VENDOR_BOOKED_TABLE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
      );
      if (response.statusCode == 200) {
        final bookedTableModel = bookedTableModelFromJson(response.body);
        bookedData.value = bookedTableModel;
        totalAvailabelCustomer.value = bookedData.length;
      }

      SmartDialog.dismiss();
      Get.to(() => const Dashboard());
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  Future<void> clearTableBooking({required int bookingId}) async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.delete(
        Uri.parse(Api.VENDOR_BOOKED_TABLE),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
        body: jsonEncode({"b_id": bookingId}),
      );
      if (response.statusCode == 200) {
        printData(response.body);
      }

      SmartDialog.dismiss();
      Get.to(() => const Dashboard());
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }

  // this is to check wether the table is booked or not
  Future<bool> checkTableBookingStatus({required int tableId}) async {
    // SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse("${Api.VENDOR_BOOKED_TABLE}/?t_id=$tableId"),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token',
        },
      );
      if (response.statusCode == 200) {
        final data = bookedTableModelFromJson(response.body);

        return data.isEmpty ? false : true;
      }

      SmartDialog.dismiss();
      return false;
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
      return false;
    }
  }
}
