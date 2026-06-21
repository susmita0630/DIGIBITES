class CartModel {
  final int id;
  final String foodName;
  final String category;
  final double discountPercentage;
  final double price;
  final String imagePath;
  int quantity;

  CartModel(
      {required this.id,
      required this.foodName,
      required this.category,
      required this.discountPercentage,
      required this.price,
      required this.imagePath,
      required this.quantity});

  Map<String, dynamic> toJson() => {
        "id": id,
        "food_name": foodName,
        "category": category,
        "discount_percentage": discountPercentage,
        "price": price,
        "photo": imagePath,
        "quantity": quantity
      };
}
