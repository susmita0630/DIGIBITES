class Transaction {
  String foodItem;
  int quantity;

  Transaction({required this.foodItem, required this.quantity});

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      foodItem: json['food_item'],
      quantity: json['quantity'],
    );
  }
}
