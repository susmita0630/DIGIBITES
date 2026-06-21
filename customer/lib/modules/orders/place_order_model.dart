class PlaceOrderModel {
  final int menueId;
  final int quantity;
  PlaceOrderModel({required this.menueId, required this.quantity});

  Map<String, dynamic> toJson() => {"m_id": menueId, "quantity": quantity};
}

class OrderItem {
  final String itemName;
  final int quantity;
  final double price;

  OrderItem(
      {required this.itemName, required this.quantity, required this.price});
}
