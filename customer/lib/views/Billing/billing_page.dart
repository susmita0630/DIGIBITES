import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/message_const.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/const/thaali_appbar.dart';
import 'package:thali_customer/controllers/orders/orders_controller.dart';
import 'package:thali_customer/modules/orders/place_order_model.dart';
import 'package:thali_customer/views/Dashboard/dashboard.dart';
import 'package:thali_customer/widget/bill_details.dart';
import 'package:thali_customer/widget/button_widget.dart';

class BillingPage extends StatelessWidget {
  BillingPage({super.key});
  final orderController = Get.put(OrderController());
  final userRating = 0.0.obs;
  final TextEditingController review = TextEditingController();

  final orderItems = <OrderItem>[].obs;
  _fetch() async {
    await orderController.getBill();
    orderItems.value = await parseOrders(orderController.billOrders.value);
  }

  @override
  Widget build(BuildContext context) {
    orderController.getBill();

    _fetch();
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "Billing Details"),
      body: Padding(
        padding: pagesPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // this is for the bill details
            Text(
              "Bill details",
              style: ThalliTextStyle.poppins600
                  .copyWith(fontSize: 18, color: Colors.black),
            ),
            // this is for the items details
            const SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Expanded(
                    flex: 1,
                    child: Text(
                      "S.N",
                      style: ThalliTextStyle.poppins600.copyWith(fontSize: 16),
                    )),
                Expanded(
                    flex: 3,
                    child: Text("Name",
                        style:
                            ThalliTextStyle.poppins600.copyWith(fontSize: 16))),
                Expanded(
                    flex: 1,
                    child: Text("QTY",
                        style:
                            ThalliTextStyle.poppins600.copyWith(fontSize: 16))),
                Expanded(
                    flex: 2,
                    child: Text("Price",
                        style:
                            ThalliTextStyle.poppins600.copyWith(fontSize: 16))),
              ],
            ),
            Obx(
              () => ListView.builder(
                shrinkWrap: true,
                itemCount: orderItems.length,
                itemBuilder: (context, index) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                          flex: 1,
                          child: Text(
                            (index + 1).toString(),
                            style: ThalliTextStyle.poppins400
                                .copyWith(fontSize: 14),
                          )),
                      Expanded(
                          flex: 3,
                          child: Text(orderItems[index].itemName,
                              style: ThalliTextStyle.poppins400
                                  .copyWith(fontSize: 14))),
                      Expanded(
                          flex: 1,
                          child: Text(orderItems[index].quantity.toString(),
                              style: ThalliTextStyle.poppins400
                                  .copyWith(fontSize: 14))),
                      Expanded(
                          flex: 2,
                          child: Text(
                              orderItems[index].price.toStringAsFixed(2),
                              style: ThalliTextStyle.poppins400
                                  .copyWith(fontSize: 14))),
                    ],
                  );
                },
              ),
            ),
            const Divider(),
            // this is for the bill details
            Obx(() => ThaliBillDetails(
                title: "Item total",
                subtitle: orderController.totalBillAmount.value.toString())),
            // this is for the review posting
            const Expanded(
              child: SizedBox(
                height: 5,
              ),
            ),
            Row(
              children: [
                OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: ffc532),
                        shape: RoundedRectangleBorder(
                            side: const BorderSide(color: ffc532),
                            borderRadius: BorderRadius.circular(8))),
                    onPressed: () {
                      showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          builder: (context) {
                            return modelButtonSheetContent();
                          });
                    },
                    child: Text(
                      "Rate us",
                      style: ThalliTextStyle.poppins400
                          .copyWith(fontSize: 14, color: Colors.black),
                    )),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                    child: CustomeButton(
                        buttonTitle: "Go To DashBoard",
                        onTap: () async {
                          Get.offAll(() => Dashboard());
                        }))
              ],
            )
          ],
        ),
      ),
    );
  }

  //  this is model buton sheet to show the rating bar
  Widget modelButtonSheetContent() {
    return Container(
      width: screenWidth,
      padding: const EdgeInsets.all(10),
      child: Padding(
        padding: pagesPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bill details",
              style: ThalliTextStyle.poppins600
                  .copyWith(fontSize: 18, color: Colors.black),
            ),
            const SizedBox(
              height: 20,
            ),
            RatingBar.builder(
              initialRating: 3,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemSize: 25,
              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (rating) {
                userRating.value = rating;
              },
            ),
            // this is for the rating description
            const SizedBox(
              height: 20,
            ),
            TextFormField(
              maxLines: 5,
              controller: review,
              decoration: InputDecoration(
                hintText: "I Love This Restaurent ",

                hintStyle: const TextStyle(fontSize: 16, color: Colors.grey),

                border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(10)), // Remove default border
              ),
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(
              height: 20,
            ),
            // this is submit button
            CustomeButton(
              buttonTitle: "Submit",
              borderRadius: 8,
              textColor: Colors.black,
              onTap: () {
                orderController.submitReviews(
                    rating: userRating.value, review: review.text);
              },
              buttonColors: const Color(0xffFBDE3F),
            ),
          ],
        ),
      ),
    );
  }

  Future<List<OrderItem>> parseOrders(String orders) async {
    List<OrderItem> orderItems = [];
    List<String> ordersList = orders.split(',');
    ordersList.removeWhere((item) => item.isEmpty);

    for (String order in ordersList) {
      List<String> orderDetails = order.split('_');
      if (orderDetails.length == 3) {
        String itemName = orderDetails[0];
        int quantity = int.tryParse(orderDetails[1]) ?? 0;
        double price = double.tryParse(orderDetails[2]) ?? 0.0;
        orderItems.add(
            OrderItem(itemName: itemName, quantity: quantity, price: price));
      }
    }

    return orderItems;
  }

  // this is for printing the bill
  Future<void> generatePDF(List<OrderItem> orderItems, double total) async {
    final pdf = pw.Document();

    // Load your custom font with Unicode support
    final fontData = await rootBundle.load("assets/fonts/OpenSans-Bold.ttf");
    final ttf = pw.Font.ttf(fontData);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                "Bill details",
                style: pw.TextStyle(fontSize: 18, font: ttf),
              ),
              pw.SizedBox(height: 20),
              // pw.TableHelper.fromTextArray(
              //   border: null,
              //   headers: ['S.N', 'Name', 'QTY', 'Price'],
              //   data: List<List<String>>.generate(orderItems.length, (index) {
              //     final order = orderItems[index];
              //     return [
              //       (index + 1).toString(),
              //       order.itemName,
              //       order.quantity.toString(),
              //       order.price.toStringAsFixed(2),
              //     ];
              //   }),
              // ),
              pw.Divider(),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    "Item total:",
                    style: pw.TextStyle(fontSize: 18, font: ttf),
                  ),
                  pw.Text(
                    total.toStringAsFixed(2),
                    style: pw.TextStyle(fontSize: 18, font: ttf),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    // Get the temporary directory to save the PDF file
    final output = await getApplicationDocumentsDirectory();

    final file = File("${output.path}/ashishBasulaPdf.pdf");

    // Write the PDF content to the file
    await file.writeAsBytes(await pdf.save()).whenComplete(() {
      showMesssage(message: "Printed Bill");
    });
  }
}
