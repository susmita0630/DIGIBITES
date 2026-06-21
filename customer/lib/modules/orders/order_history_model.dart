import 'dart:convert';

List<OrderHistoryModel> orderHistoryModelFromJson(String str) =>
    List<OrderHistoryModel>.from(
        json.decode(str).map((x) => OrderHistoryModel.fromJson(x)));

class OrderHistoryModel {
  final int id;
  final String restaurantUsername;
  final String customerUsername;
  final Map<String, int> foodQuantities;
  final String amount;
  final String paymentTime;
  final String paymentMethod;

  OrderHistoryModel({
    required this.id,
    required this.restaurantUsername,
    required this.customerUsername,
    required this.foodQuantities,
    required this.amount,
    required this.paymentTime,
    required this.paymentMethod,
  });

  // Factory method to create Order objects from JSON

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) {
    // Parse food quantities from the string
    Map<String, int> parsedFoodQuantities = {};
    List<String> items = json['food_quantity'].split(',');
    for (var item in items) {
      List<String> parts = item.trim().split('_');
      if (parts.length == 2) {
        parsedFoodQuantities[parts[0].trim()] =
            int.tryParse(parts[1].trim()) ?? 0;
      }
    }

    return OrderHistoryModel(
      id: json['id'],
      restaurantUsername: json['r_username'],
      customerUsername: json['c_username'],
      foodQuantities: parsedFoodQuantities,
      amount: json['amount'],
      paymentTime: json['payment_time'],
      paymentMethod: json['payment_method'],
    );
  }
}
