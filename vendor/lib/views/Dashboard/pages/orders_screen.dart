import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/views/manageTables/tableOrders/see_table_orders.dart';
import 'package:thali_vendor/widget/app_bar_varients.dart';

import '../../../const/text_style_const.dart';
import '../../../controllers/BookedTableController/booked_table_controller.dart';

class OrdersScreen extends StatelessWidget {
  OrdersScreen({super.key});
  final bookedTableController = Get.put(BookedTableController());
  final int clickedTableId = 0;
  _fetchTableData() async {
    await Get.put(BookedTableController()).getTableData();
  }

  @override
  Widget build(BuildContext context) {
    _fetchTableData();
    return Scaffold(
      appBar: appWithBackground(title: "Orders"),
      body: Padding(
        padding: pagesPadding,
        child: Obx(
          () => bookedTableController.bookedData.isEmpty
              ? Center(child: SvgPicture.asset("assets/images/noOrder.svg"))
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1.2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10),
                  itemCount: bookedTableController.bookedData.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onLongPress: () {
                        showDeleteDialog(context,
                            bookedTableController.bookedData[index].id);
                      },
                      onTap: () {
                        Get.to(() => SeeTableOrders(
                              userName: bookedTableController
                                  .bookedData[index].cUsername,
                              customerTableId:
                                  bookedTableController.bookedData[index].tId,
                            ));
                      },
                      child: Container(
                        height: 20,
                        width: 50,
                        decoration: BoxDecoration(
                            color: index % 2 == 0
                                ? const Color.fromARGB(134, 236, 234, 234)
                                : Colors.lightGreen.shade100,
                            borderRadius: BorderRadius.circular(8)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Table ${String.fromCharCodes(List.filled(3 - (index + 1).toString().length, 48))}${bookedTableController.bookedData[index].tId}",
                              style: ThalliTextStyle.monserrateW400.copyWith(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "Occupied",
                              style: ThalliTextStyle.monserrateW200.copyWith(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  void showDeleteDialog(BuildContext context, int tableId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear Booking '),
          content: const Text('Are you sure you want to Cleare this Booking ?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the alert dialog
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                bookedTableController.clearTableBooking(bookingId: tableId);
                await bookedTableController.getTableData();
                Get.back();
              },
              child: const Text(
                'Yes',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
