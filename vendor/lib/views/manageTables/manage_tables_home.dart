import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:thali_vendor/const/support_data.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/const/thaali_appbar.dart';
import 'package:thali_vendor/controllers/BookedTableController/booked_table_controller.dart';

import 'package:thali_vendor/controllers/table/vendor_table_controller.dart';
import 'package:thali_vendor/views/createTable/create_table.dart';
import 'package:thali_vendor/widget/button_widget.dart';

import '../../const/app_const.dart';

class ManageTableHome extends StatelessWidget {
  ManageTableHome({super.key});
  final totalTable = 0.obs;
  final totalReserved = 0.obs;
  final vendorTableController = Get.put(VendorTableController());
  final bookedTableController = Get.put(BookedTableController());
  _fetchData() async {
    await vendorTableController.getTable();
    totalTable.value = vendorTableController.foodTableData.length;
    totalReserved.value = bookedTableController.bookedData.length;
  }

  @override
  Widget build(BuildContext context) {
    _fetchData();

    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "Table & Space"),
      body: Obx(
        () => vendorTableController.isLoading.isFalse
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: pagesPadding,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: E5E5E575),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Summary",
                            style: ThalliTextStyle.monserrateW400.copyWith(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Text(
                              "Tables",
                              style: ThalliTextStyle.monserrateW200.copyWith(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ),

                          Obx(
                            () => LinearProgressIndicator(
                              color: Colors.cyan,
                              value: totalReserved.value > 0.0
                                  ? (totalAvailabelCustomer / totalTable.value)
                                  : 0,
                            ),
                          ),
                          // this is the row defining the table space and the able related data
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: Obx(
                                  () => columnText(
                                    value: totalTable.value.toString(),
                                    title: "space",
                                    textColors: Colors.black45,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Obx(
                                  () => columnText(
                                    value: totalReserved.value.toString(),
                                    title: "occupied",
                                    textColors: Colors.green,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          CustomeButton(
                            buttonTitle: "Create Table",
                            onTap: () {
                              Get.to(() => const CreateTable());
                            },
                          ),
                        ],
                      ),
                    ),
                    // this is for the table edit options
                    Expanded(
                      child: Obx(
                        () => ListView.builder(
                          itemCount: vendorTableController.foodTableData.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: ListTile(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    showDragHandle: true,
                                    isScrollControlled: true,
                                    builder: (context) {
                                      return buttonSheet(
                                        tableId: vendorTableController
                                            .foodTableData[index]
                                            .id!,
                                        qrCode:
                                            vendorTableController
                                                .foodTableData[index]
                                                .qrCode ??
                                            "",
                                        context: context,
                                      );
                                    },
                                  );
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: const BorderSide(color: E5E5E575),
                                ),
                                title: Text(
                                  "Table ${vendorTableController.foodTableData[index].tName}",
                                  style: ThalliTextStyle.monserrateW800
                                      .copyWith(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                ),
                                trailing: Chip(
                                  backgroundColor: Colors.green.shade100,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    side: const BorderSide(
                                      color: Colors.transparent,
                                    ),
                                  ),
                                  label: FutureBuilder<bool>(
                                    future: bookedTableController
                                        .checkTableBookingStatus(
                                          tableId: vendorTableController
                                              .foodTableData[index]
                                              .id!,
                                        ),
                                    builder:
                                        (
                                          BuildContext context,
                                          AsyncSnapshot<bool> foodNameSnapshot,
                                        ) {
                                          if (foodNameSnapshot
                                                  .connectionState ==
                                              ConnectionState.waiting) {
                                            return Text(
                                              'Loading...', // or any placeholder text while fetching data
                                              style: ThalliTextStyle
                                                  .monserrateW400
                                                  .copyWith(
                                                    fontSize: 14,
                                                    color: Colors.black,
                                                  ),
                                            );
                                          } else if (foodNameSnapshot
                                              .hasError) {
                                            return Text(
                                              'Error: ${foodNameSnapshot.error}', // Show error message if fetching data fails
                                              style: ThalliTextStyle
                                                  .monserrateW400
                                                  .copyWith(
                                                    fontSize: 14,
                                                    color: Colors.black,
                                                  ),
                                            );
                                          }
                                          // Show the food name once the future is resolved
                                          return foodNameSnapshot.data == true
                                              ? Text(
                                                  "Occupied",
                                                  style: ThalliTextStyle
                                                      .monserrateW800
                                                      .copyWith(
                                                        fontSize: 14,
                                                        color: Colors.green,
                                                      ),
                                                )
                                              : Text(
                                                  "Open",
                                                  style: ThalliTextStyle
                                                      .monserrateW800
                                                      .copyWith(
                                                        fontSize: 14,
                                                        color: Colors.blue,
                                                      ),
                                                );
                                        },
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  // this is for the buton buttonsheet
  Widget buttonSheet({required int tableId, required String qrCode, required BuildContext context}) {
    return SingleChildScrollView(
      child: Padding(
        padding: pagesPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            QrImageView(
              data: qrCode,
              version: QrVersions.auto,
              size: 320,
              gapless: true,
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 20),

            // this is for the edit and delete table
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    Get.to(() => const CreateTable());
                  },
                  icon: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.red.shade100,
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/icons/edit.svg",
                            height: 24,
                            width: 24,
                            colorFilter: const ColorFilter.mode(
                              Colors.black,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Edit",
                        style: ThalliTextStyle.monserrateW400.copyWith(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    vendorTableController.deleteTable(id: tableId);
                    Navigator.pop(context);
                  },
                  icon: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.red.shade100,
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/icons/trash-2.svg",
                            height: 24,
                            width: 24,
                            colorFilter: const ColorFilter.mode(
                              Colors.red,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Delete",
                        style: ThalliTextStyle.monserrateW400.copyWith(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget columnText({
    required String value,
    required String title,
    required Color textColors,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: ThalliTextStyle.monserrateW400.copyWith(
            fontSize: 14,
            color: textColors,
          ),
        ),
        Text(
          title,
          style: ThalliTextStyle.monserrateW400.copyWith(
            fontSize: 14,
            color: textColors,
          ),
        ),
      ],
    );
  }
}
