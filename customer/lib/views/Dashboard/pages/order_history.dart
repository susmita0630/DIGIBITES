import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/thaali_appbar.dart';
import 'package:thali_customer/controllers/orders/order_history_controller.dart';
import 'package:thali_customer/modules/orders/order_history_model.dart';

import '../../../const/app_const.dart';
import '../../../const/text_style_const.dart';

class OrderHistoryPage extends StatelessWidget {
  OrderHistoryPage({super.key});

  final orderHistoryController = Get.put(OrderHistoryController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "OrderHistory"),
      body: FutureBuilder(
        future: orderHistoryController.getOrderHistoryData(),
        builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return Obx(
              () => ListView.builder(
                itemCount: orderHistoryController.orderHistoryModelData.length,
                itemBuilder: (BuildContext context, int index) {
                  OrderHistoryModel order =
                      orderHistoryController.orderHistoryModelData[index];
                  return Card(
                    margin: const EdgeInsets.all(10.0),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order ID: ${order.id}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 5.0),
                          Text(
                            'Restaurant Username: ${order.restaurantUsername}',
                          ),
                          Text('Customer Username: ${order.customerUsername}'),
                          const SizedBox(height: 5.0),
                          // Display Food Quantities in tabular form
                          Table(
                            columnWidths: const {
                              0: FlexColumnWidth(4),
                              1: FlexColumnWidth(1),
                            },
                            children: order.foodQuantities.entries.map((entry) {
                              return TableRow(
                                children: [
                                  TableCell(
                                    child: Text(
                                      entry.key,
                                      style: ThalliTextStyle.poppins600
                                          .copyWith(fontSize: 14),
                                    ),
                                  ),
                                  TableCell(
                                    child: Text(
                                      entry.value.toString(),
                                      style: ThalliTextStyle.poppins600
                                          .copyWith(fontSize: 14),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 5.0),
                          Text('Amount: ${order.amount}'),
                          Text('Payment Time: ${order.paymentTime}'),
                          Text('Payment Method:E-sewa'),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}

class OrderHIstoryCard extends StatelessWidget {
  const OrderHIstoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // this is for the item photo
            Expanded(
              flex: 1,
              child: SizedBox(
                height: 83.23,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    "https://s3-alpha-sig.figma.com/img/b7f9/e853/0da1866413fbabba1e367712701eb602?Expires=1710115200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=BRrFxfZZ8gcPdhX0h2fB9yx6U~c9Lt0KjODMUX3bMns9Fml2qNhDRguPt40H871QrMbEfWuC4cn~yJO0WVrS6ZK8LegYun6NJcSzuwQZ3LYDS3ltKTqDQeB8ksBRFSu6YUH4IoJ8xcgY1PFTeJR8r5TiJyZ6646YcnzsZ65MvXvMK9x5FOTU~m7UQ6iR4FEiGkcw6kUVCOgXWdlfz4gyI~z6w15kLe5VtguggN1nnVoqlxOB5bHxXLV~9c6VFl6-EOTXm05PnB8Yf99oivisSssgHcFTBnyBB1~nEEYpFWC3rjMEWC6HHgBpSEqU2UqFr~sgwA~vAsnuQ1CISyodBQ__",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // this is for the other details of the cards
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "Malai Soya Chap",
                      style: ThalliTextStyle.poppins500.copyWith(
                        fontSize: 16,
                        color: PRIMARY,
                      ),
                    ),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [Icon(Icons.star, size: 12), Text("4.0 (500+)")],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "\$45.00",
                    style: ThalliTextStyle.poppins400.copyWith(
                      fontSize: 14,
                      color: PRIMARY,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
