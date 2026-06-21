import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/support_data.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/controllers/BookedTableController/booked_table_controller.dart';
import 'package:thali_vendor/controllers/location/user_location_controller.dart';
import 'package:thali_vendor/controllers/table/table_orders_controller.dart';
import 'package:thali_vendor/modules/BookedTable/booked_table_model.dart';
import 'package:thali_vendor/modules/orderModel/user_order_model.dart';

import 'package:thali_vendor/views/Dashboard/pages/manage_profile.dart';

import 'package:thali_vendor/views/ManageMenue/addmenue/add_menue.dart';

import 'package:thali_vendor/views/createTable/create_table.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isClicked = false;
  final bookedTableController = Get.put(BookedTableController());
  int clickedTableId = 0;
  _fetchTableData() async {
    await Get.put(BookedTableController()).getTableData();
    bookedTableController.addListener(() {
      // bookedTableController.showNotification("title", "body");
    });
  }

  @override
  Widget build(BuildContext context) {
    final locationController = Get.put(GetUserLocationController());

    _fetchTableData();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // do somethings
            Get.to(() => const ManageProfile());
          },
          icon: SvgPicture.asset("assets/images/menue.svg"),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_pin),
            Obx(
              () => locationController.placemark.isEmpty
                  ? Text(
                      "Pokhara, Nepal",
                      style: ThalliTextStyle.monserrateW400.copyWith(
                        fontSize: 18,
                      ),
                    )
                  : Text(
                      "${locationController.placemark.first.subAdministrativeArea!},${locationController.placemark.first.locality!}",
                      style: ThalliTextStyle.monserrateW400.copyWith(
                        fontSize: 18,
                      ),
                    ),
            ),
          ],
        ),
        centerTitle: true,
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       Get.to(() => const ActivityScreen(),
        //           transition: Transition.fadeIn,
        //           duration: const Duration(milliseconds: 500));
        //     },
        //     icon: Badge(
        //       backgroundColor: themeColor,
        //       label: const Text("3"),
        //       child: SvgPicture.asset("assets/icons/bell.svg"),
        //     ),
        //   ),
        //   const SizedBox(width: 10),
        // ],
      ),
      body: Padding(
        padding: pagesPadding,
        child: Column(
          children: [
            isClicked
                ? CustomerTableData(customerTableId: clickedTableId)
                : buildMainContainer(),
            const SizedBox(height: 30),
            buildGridView(),
          ],
        ),
      ),
    );
  }

  Widget buildMainContainer() {
    return Container(
      height: 200,
      width: Get.width,
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 248, 245, 245),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(61)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildCenterContainer(),
          const SizedBox(height: 20),
          buildMenuButtonsRow(),
        ],
      ),
    );
  }

  Widget buildCenterContainer() {
    return Center(
      child: Container(
        height: 80,
        width: 160,
        decoration: BoxDecoration(
          color: ffc532,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Obx(
                    () => Text(
                      totalAvailabelCustomer.value.toString(),
                      style: ThalliTextStyle.monserrateW800.copyWith(
                        fontSize: 35,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    "CUSTOMERS",
                    style: ThalliTextStyle.monserrateW800.copyWith(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              left: 1,
              child: SvgPicture.asset("assets/images/confetti.svg"),
            ),
            Positioned(
              bottom: 0,
              right: 1,
              child: SvgPicture.asset("assets/images/confit_right.svg"),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMenuButtonsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        buildAddMenuButton(() => Get.to(() => const AddMenue()), "Add menu"),
        buildAddMenuButton(
          () => Get.to(() => const CreateTable()),
          "Add Table",
        ),
      ],
    );
  }

  Widget buildAddMenuButton(VoidCallback onTap, String text) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          SvgPicture.asset("assets/images/blue_card.svg"),
          Positioned(
            left: 10,
            child: Column(
              children: [
                const Icon(Icons.add, size: 60, color: Colors.white),
                Text(
                  text,
                  style: ThalliTextStyle.monserrateW400.copyWith(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildGridView() {
    return Obx(
      () => bookedTableController.bookedData.isEmpty
          ? Center(
              child: Column(
                children: [
                  SvgPicture.asset("assets/images/noOrder.svg"),
                  const SizedBox(height: 10),
                  Text(
                    "No Booking At All",
                    style: ThalliTextStyle.monserrateW800.copyWith(
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            )
          : Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemCount: bookedTableController.bookedData.length,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        isClicked = !isClicked;
                        clickedTableId =
                            bookedTableController.bookedData[index].tId;
                      });
                    },
                    child: TableContainer(
                      bookedTableData: bookedTableController.bookedData[index],
                    ),
                  );
                },
              ),
            ),
    );
  }
}

class TableContainer extends StatelessWidget {
  final BookedTableModel bookedTableData;
  const TableContainer({Key? key, required this.bookedTableData})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset("assets/images/green_card.svg"),
        Positioned(
          left: 18,
          top: 30,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Table ${bookedTableData.tId}",
                style: ThalliTextStyle.monserrateW800.copyWith(
                  fontSize: 12,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                "Occupied",
                style: ThalliTextStyle.monserrateW800.copyWith(
                  fontSize: 14,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CustomerTableData extends StatelessWidget {
  final int customerTableId;

  const CustomerTableData({super.key, required this.customerTableId});

  @override
  Widget build(BuildContext context) {
    final tableOrders = Get.put(TableOrdersController());
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xff92E3A9)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            "Table $customerTableId",
            style: ThalliTextStyle.monserrateW800.copyWith(
              fontSize: 14,
              color: Colors.black,
            ),
          ),
          const Divider(thickness: 1.5),
          // Row for the header items
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Text(
                  "S.N",
                  style: ThalliTextStyle.monserrateW800.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Text(
                  "Name",
                  style: ThalliTextStyle.monserrateW800.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  "QTY",
                  style: ThalliTextStyle.monserrateW800.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  "Time",
                  style: ThalliTextStyle.monserrateW800.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          // ListView for the customer data
          SizedBox(
            height: 200,
            child: FutureBuilder<List<CustomerOrderModel>>(
              future: tableOrders.getTableOrders(tableId: customerTableId),
              builder:
                  (
                    BuildContext context,
                    AsyncSnapshot<List<CustomerOrderModel>> snapshot,
                  ) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child:
                            CircularProgressIndicator(), // Show loading indicator while fetching data
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          'Error: ${snapshot.error}',
                        ), // Show error message if fetching data fails
                      );
                    }
                    return ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                (index + 1).toString(),
                                style: ThalliTextStyle.monserrateW400.copyWith(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: FutureBuilder<String>(
                                future: tableOrders.getTableOrdersFoodName(
                                  menueId: snapshot.data![index].mId,
                                ),
                                builder:
                                    (
                                      BuildContext context,
                                      AsyncSnapshot<String> foodNameSnapshot,
                                    ) {
                                      if (foodNameSnapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Text(
                                          'Loading...', // or any placeholder text while fetching data
                                          style: ThalliTextStyle.monserrateW400
                                              .copyWith(
                                                fontSize: 14,
                                                color: Colors.black,
                                              ),
                                        );
                                      } else if (foodNameSnapshot.hasError) {
                                        return Text(
                                          'Error: ${foodNameSnapshot.error}', // Show error message if fetching data fails
                                          style: ThalliTextStyle.monserrateW400
                                              .copyWith(
                                                fontSize: 14,
                                                color: Colors.black,
                                              ),
                                        );
                                      }
                                      // Show the food name once the future is resolved
                                      return Text(
                                        foodNameSnapshot.data ??
                                            "", // Display the fetched food name
                                        style: ThalliTextStyle.monserrateW400
                                            .copyWith(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                      );
                                    },
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                "x${snapshot.data![index].quantity}",
                                style: ThalliTextStyle.monserrateW400.copyWith(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                snapshot.data![index].oTime
                                    .toString()
                                    .split(" ")
                                    .first,
                                style: ThalliTextStyle.monserrateW400.copyWith(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
            ),
          ),
        ],
      ),
    );
  }
}
