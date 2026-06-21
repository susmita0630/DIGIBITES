import 'package:get/get.dart';
import 'package:thali_customer/const/enum_data.dart';
import 'package:thali_customer/const/message_const.dart';
import 'package:thali_customer/modules/cart/cart_model.dart';
import 'package:thali_customer/views/Dashboard/pages/cart_page.dart';

class CartController extends GetxController {
  Map<String, CartModel> _items = {};

  Map<String, CartModel> get items {
    return {..._items};
  }

  int get itemsCount {
    return _items.length;
  }

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total +=
          (cartItem.price - cartItem.discountPercentage) * cartItem.quantity;
    });
    return total;
  }

  // this is used to add items in the cart
  void addItems({required CartModel cartData, CartAddPage? routeOfPage}) {
    if (_items.containsKey(cartData.id.toString())) {
      _items.update(
          cartData.id.toString(),
          (existingCartItems) => CartModel(
              id: cartData.id,
              foodName: cartData.foodName,
              category: cartData.category,
              discountPercentage: cartData.discountPercentage,
              price: cartData.price,
              imagePath: cartData.imagePath,
              quantity: existingCartItems.quantity + 1));
      if (routeOfPage == CartAddPage.details) {
        showMesssage(message: "Already Exists ");
        Get.to(() => CartPage());
      } else {
        // do nothings
      }
    } else {
      _items.putIfAbsent(cartData.id.toString(), () => cartData);
      showMesssage(message: "Sucessfully Added");
    }
    update();
  }
// this is used to remove the cart items

  void decrementCartProduct({required CartModel cartData}) {
    if (_items.containsKey(cartData.id.toString())) {
      _items.update(
          cartData.id.toString(),
          (existingCartItems) => CartModel(
              id: cartData.id,
              foodName: cartData.foodName,
              category: cartData.category,
              discountPercentage: cartData.discountPercentage,
              price: cartData.price,
              imagePath: cartData.imagePath,
              quantity: existingCartItems.quantity - 1));
    }
    update();
  }

  // remove items form the cart
  void removeItems(String productId) {
    _items.remove(productId);
    update();
  }

  void clear() {
    _items = {};
    update();
  }
}
