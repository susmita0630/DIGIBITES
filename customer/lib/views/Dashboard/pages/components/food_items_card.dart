import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/controllers/cart/cart_controller.dart';
import 'package:thali_customer/modules/cart/cart_model.dart';

class MayaFoodItemsCard extends StatelessWidget {
  final CartModel cartItemsData;
  const MayaFoodItemsCard({super.key, required this.cartItemsData});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.put(CartController());
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(8)),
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
                    cartItemsData.imagePath,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // this is for the other details of the cards
            const SizedBox(
              width: 10,
            ),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      cartItemsData.foodName,
                      style: ThalliTextStyle.poppins500
                          .copyWith(fontSize: 16, color: PRIMARY),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.star,
                        size: 12,
                      ),
                      Text(
                        "Get Discount Up To ${cartItemsData.discountPercentage}",
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Rs.${cartItemsData.price}",
                    style: ThalliTextStyle.poppins400
                        .copyWith(fontSize: 14, color: PRIMARY),
                  ),
                ],
              ),
            ),
            Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 35,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: const Color(0xffFBDE3F),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  if (cartItemsData.quantity > 1) {
                                    cartController.decrementCartProduct(
                                        cartData: cartItemsData);
                                  } else {
                                    cartController.removeItems(
                                        cartItemsData.id.toString());
                                  }
                                },
                                icon: const Icon(
                                  Icons.remove,
                                  size: 24,
                                )),
                          ),
                          Text(
                            cartItemsData.quantity.toString(),
                            style: ThalliTextStyle.poppins600
                                .copyWith(fontSize: 14, color: Colors.black),
                          ),
                          Expanded(
                            child: GetBuilder<CartController>(
                              init: CartController(),
                              builder: (controller) {
                                return IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () {
                                      cartController.addItems(
                                          cartData: cartItemsData);
                                    },
                                    icon: const Icon(
                                      Icons.add,
                                      size: 24,
                                    ));
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
