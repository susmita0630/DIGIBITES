import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/const/thaali_appbar.dart';
import 'package:thali_vendor/modules/orderModel/user_order_model.dart';

import '../../../const/enum_data.dart';
import '../../../controllers/table/table_orders_controller.dart';

class SeeTableOrders extends StatefulWidget {
  final String userName;
  final int customerTableId;
  const SeeTableOrders(
      {super.key, required this.userName, required this.customerTableId});

  @override
  State<SeeTableOrders> createState() => _SeeTableOrdersState();
}

class _SeeTableOrdersState extends State<SeeTableOrders> {
  final tableOrders = Get.put(TableOrdersController());
  OrderStatus selectedStatus = OrderStatus.Pending;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "Table orders"),
      body: Padding(
        padding: pagesPadding,
        child: FutureBuilder<List<CustomerOrderModel>>(
          future: tableOrders.getTableOrders(tableId: widget.customerTableId),
          builder: (BuildContext context,
              AsyncSnapshot<List<CustomerOrderModel>> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (snapshot.data!.isEmpty) {
              return SvgPicture.asset("assets/images/noOrder.svg");
            } else {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (BuildContext context, int index) {
                  return buildListTile(context, snapshot.data![index]);
                },
              );
            }
          },
        ),
      ),
    );
  }

  Widget buildListTile(BuildContext context, CustomerOrderModel orderModel) {
    return ListTile(
      onTap: () {
        showModalBottomSheet(
          context: context,
          showDragHandle: true,
          builder: (context) {
            return IntrinsicHeight(child: buttonSheetContent(orderModel));
          },
        );
      },
      title: buildFutureText(
          tableOrders.getTableOrdersFoodName(menueId: orderModel.mId)),
      leading: buildFutureImage(tableOrders.getTableOrdersFoodName(
          menueId: orderModel.mId, type: "P")),
      subtitle: buildSubtitle(orderModel),
      trailing: buildTrailing(
          future: tableOrders.getTableOrdersFoodName(
              menueId: orderModel.mId, type: "A")),
    );
  }

  Widget buildFutureText(Future<String> future) {
    return FutureBuilder<String>(
      future: future,
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text('Loading...',
              style: ThalliTextStyle.monserrateW400
                  .copyWith(fontSize: 14, color: Colors.black));
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}',
              style: ThalliTextStyle.monserrateW400
                  .copyWith(fontSize: 14, color: Colors.black));
        } else {
          return Text(snapshot.data ?? "",
              style: ThalliTextStyle.monserrateW400
                  .copyWith(fontSize: 14, color: Colors.black));
        }
      },
    );
  }

  Widget buildFutureImage(Future<String> future) {
    return FutureBuilder<String>(
      future: future,
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text('Loading...',
              style: ThalliTextStyle.monserrateW400
                  .copyWith(fontSize: 14, color: Colors.black));
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}',
              style: ThalliTextStyle.monserrateW400
                  .copyWith(fontSize: 14, color: Colors.black));
        } else {
          return const CircleAvatar(
            backgroundImage: NetworkImage(
                "https://www.eatthis.com/wp-content/uploads/sites/4/2019/07/pizza-burger.jpg"),
          );
        }
      },
    );
  }

  Widget buildSubtitle(CustomerOrderModel orderModel) {
    print(orderModel.served);
    return Row(
      children: [
        Chip(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
              side: const BorderSide(color: Colors.transparent)),
          visualDensity: const VisualDensity(vertical: -4),
          backgroundColor: Colors.green.shade50,
          label: orderModel.served != null
              ? Text(orderModel.served == "Y" ? "Served" : orderModel.served,
                  style: ThalliTextStyle.monserrateW400
                      .copyWith(fontSize: 14, color: Colors.green))
              : Text("Pending",
                  style: ThalliTextStyle.monserrateW400
                      .copyWith(fontSize: 14, color: Colors.red)),
        ),
      ],
    );
  }

  Widget buildTrailing({required Future<String> future, bool? isIcon}) {
    return FutureBuilder<String>(
      future: future,
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text('Loading...',
              style: ThalliTextStyle.monserrateW400
                  .copyWith(fontSize: 14, color: Colors.black));
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}',
              style: ThalliTextStyle.monserrateW400
                  .copyWith(fontSize: 14, color: Colors.black));
        } else {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Rs${snapshot.data}",
                  style: ThalliTextStyle.monserrateW800
                      .copyWith(fontSize: 14, color: Colors.green)),
              IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset("assets/icons/chevron-down.svg")),
            ],
          );
        }
      },
    );
  }

  Widget buttonSheetContent(CustomerOrderModel orderModel) {
    return Column(
      children: [
        ListTile(
          title: buildFutureText(
              tableOrders.getTableOrdersFoodName(menueId: orderModel.mId)),
          leading: const CircleAvatar(
            backgroundImage: NetworkImage(
                "https://www.eatthis.com/wp-content/uploads/sites/4/2019/07/pizza-burger.jpg"),
          ),
          subtitle: buildSubtitle(orderModel),
          trailing: buildTrailing(
              future: tableOrders.getTableOrdersFoodName(
                  menueId: orderModel.mId, type: "A"),
              isIcon: false),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: const Color.fromARGB(31, 160, 158, 158), width: 1)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: Text("Table ${widget.customerTableId}",
                      style: ThalliTextStyle.monserrateW800
                          .copyWith(fontSize: 16, color: Colors.black)),
                  subtitle: Text("by:${widget.userName}",
                      style: ThalliTextStyle.monserrateW400
                          .copyWith(fontSize: 16, color: GRAY_50)),
                  trailing: Text("${orderModel.oTime}",
                      style: ThalliTextStyle.monserrateW800
                          .copyWith(fontSize: 12, color: GRAY_50)),
                ),
                const Divider(color: GRAY_50, endIndent: 10, indent: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                          child: buildFutureText(
                              tableOrders.getTableOrdersFoodName(
                                  menueId: orderModel.mId))),
                      Expanded(
                          child: Text("QTY:${orderModel.quantity}",
                              style: ThalliTextStyle.monserrateW200.copyWith(
                                  fontSize: 16, color: Colors.black))),
                      buildTrailing(
                          future: tableOrders.getTableOrdersFoodName(
                              menueId: orderModel.mId, type: "A")),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text("Order Status",
                      style: ThalliTextStyle.monserrateW400
                          .copyWith(fontSize: 16, color: Colors.black)),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: GRAY_50, width: 1)),
                    child: DropdownButton<OrderStatus>(
                      value: selectedStatus,
                      elevation: 0,
                      underline: const SizedBox(),
                      onChanged: (newValue) {
                        setState(() {
                          selectedStatus = newValue!;
                          if (newValue == OrderStatus.Served) {
                            tableOrders.updateOrderStatus(
                                tableId: orderModel.id, status: 'Y');
                          }
                          if (newValue == OrderStatus.Cancelled) {
                            tableOrders.updateOrderStatus(
                                tableId: orderModel.id, status: 'cancelled');
                          }
                        });
                      },
                      isExpanded: true,
                      items: OrderStatus.values.map((status) {
                        return DropdownMenuItem<OrderStatus>(
                          value: status,
                          child: Row(
                            children: [
                              buildStatusIndicator(status),
                              const SizedBox(width: 8),
                              Text(getStatusText(status)),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildStatusIndicator(OrderStatus status) {
    Color indicatorColor;
    switch (status) {
      case OrderStatus.Served:
        indicatorColor = Colors.green;
        break;
      case OrderStatus.Pending:
        indicatorColor = Colors.yellow;
        break;
      case OrderStatus.Cancelled:
        indicatorColor = Colors.red;
        break;
    }

    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(shape: BoxShape.circle, color: indicatorColor),
    );
  }

  String getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.Served:
        return "Served";
      case OrderStatus.Pending:
        return "Pending";
      case OrderStatus.Cancelled:
        return "Cancelled";
      default:
        return "";
    }
  }
}
