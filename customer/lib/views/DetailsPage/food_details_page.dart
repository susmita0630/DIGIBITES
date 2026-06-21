import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/const/thaali_appbar.dart';
import 'package:thali_customer/controllers/cart/cart_controller.dart';
import 'package:thali_customer/modules/cart/cart_model.dart';
import 'package:thali_customer/modules/menue/customer_menue_model.dart';

import '../../const/enum_data.dart';
import '../../widget/button_widget.dart';

class FoodDetailsPage extends StatelessWidget {
  final MenuModel menuModel;
  const FoodDetailsPage({super.key, required this.menuModel});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.put(CartController());
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "Food Details"),
      body: Padding(
        padding: pagesPadding,
        child: Column(
          children: [
            // this is for the image of the products
            Image.network(
              menuModel.photo!,
              height: 207,
              width: screenWidth,
              fit: BoxFit.contain,
            ),
            Center(
              child: Text(
                menuModel.foodName.toUpperCase(),
                style: ThalliTextStyle.poppins600.copyWith(fontSize: 26),
              ),
            ),
            Center(
              child: Text(
                "Rs ${menuModel.price}",
                style: ThalliTextStyle.poppins600.copyWith(fontSize: 26),
              ),
            ),
            Text(
              menuModel.description,
              style: ThalliTextStyle.poppins400.copyWith(fontSize: 14),
            ),
            // this is for the food availability and the category
            Row(
              children: [
                RawChip(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side:
                            const BorderSide(color: Colors.green, width: 1.5)),
                    label: Text(menuModel.category,
                        style:
                            ThalliTextStyle.poppins400.copyWith(fontSize: 14))),
                const Spacer(),
                // this is for the available
                Text("Available",
                    style: ThalliTextStyle.poppins400.copyWith(fontSize: 14)),
                Transform.scale(
                    scale: 0.8,
                    child: Switch(
                        activeColor: Colors.green,
                        value: menuModel.available == "Y" ? true : false,
                        onChanged: (val) {}))
              ],
            ),
            const Expanded(
              child: SizedBox(
                height: 10,
              ),
            ),
            CustomeButton(
              buttonTitle: "Add 1 to cart",
              borderRadius: 100,
              textColor: Colors.black,
              onTap: () {
                // this is to add the food items in the cart
                CartModel cartData = CartModel(
                    id: menuModel.id,
                    foodName: menuModel.foodName,
                    category: menuModel.category,
                    discountPercentage:
                        double.parse(menuModel.discountPercentage),
                    price: double.parse(menuModel.price),
                    imagePath: menuModel.photo ?? "hasha",
                    quantity: 1);
                cartController.addItems(
                    cartData: cartData, routeOfPage: CartAddPage.details);
              },
              buttonColors: const Color(0xffFBDE3F),
            ),
          ],
        ),
      ),
    );
  }
}
