import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/controllers/cart/cart_controller.dart';
import 'package:thali_customer/controllers/orders/orders_controller.dart';
import 'package:thali_customer/modules/orders/place_order_model.dart';
import 'package:thali_customer/views/Dashboard/dashboard.dart';
import 'package:thali_customer/widget/button_widget.dart';

import '../../../const/app_const.dart';
import '../../../const/thaali_appbar.dart';

import 'components/food_items_card.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});
  final cartController = Get.put(CartController());
  final placeOrderController = Get.put(OrderController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "My Cart "),
      body: SafeArea(
        child: Padding(
          padding: pagesPadding,
          child: Column(
            children: [
              // this is for the search items list
              Expanded(
                child: GetBuilder<CartController>(builder: (controller) {
                  if (controller.items.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: SvgPicture.asset(
                                "assets/images/empty_cart.svg")),
                        const SizedBox(
                          height: 10,
                        ),
                        CustomeButton(
                          buttonTitle: "Add items",
                          borderRadius: 8,
                          textColor: Colors.black,
                          onTap: () {
                            Get.to(() => Dashboard());
                          },
                          buttonColors: const Color(0xffFBDE3F),
                        ),
                      ],
                    );
                  }
                  return ListView.builder(
                    itemCount: cartController.items.length,
                    itemBuilder: (BuildContext context, int index) {
                      return MayaFoodItemsCard(
                        cartItemsData:
                            cartController.items.values.toList()[index],
                      );
                    },
                  );
                }),
              ),

              // this is  for the bill details and the check out screen
              GetBuilder<CartController>(builder: (controller) {
                if (controller.items.isNotEmpty) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Subtotal",
                                style: ThalliTextStyle.poppins500.copyWith(
                                    fontSize: 20, color: Colors.black),
                              ),
                              GetBuilder<CartController>(builder: (controller) {
                                return Text(
                                  "Rs ${controller.totalAmount}",
                                  style: ThalliTextStyle.poppins500.copyWith(
                                      fontSize: 20, color: Colors.black),
                                );
                              })
                            ],
                          ),
                          // this is for the custome button
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: CustomeButton(
                              buttonTitle: "Place Order",
                              borderRadius: 100,
                              textColor: Colors.black,
                              onTap: () {
                                // Get.to(
                                //     () => const OrderPlacedSucessfullyPage());
                                List<PlaceOrderModel> ordersData = [];

                                for (var element
                                    in cartController.items.values) {
                                  ordersData.add(PlaceOrderModel(
                                      menueId: element.id,
                                      quantity: element.quantity));
                                }
                                placeOrderController.placeOrders(
                                    ordersData: ordersData);
                              },
                              buttonColors: const Color(0xffFBDE3F),
                            ),
                          ),
                          CustomeButton(
                            buttonTitle: "Add items",
                            borderRadius: 100,
                            textColor: Colors.black,
                            onTap: () {
                              Get.to(() => Dashboard());
                            },
                            buttonColors: const Color(0xffFBDE3F),
                          ),
                          const SizedBox(
                            height: 20,
                          )
                        ],
                      ),
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              })
            ],
          ),
        ),
      ),
    );
  }
}
