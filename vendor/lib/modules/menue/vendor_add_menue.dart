import 'dart:convert';

List<MenuModel> menuModelsFromJson(String str) =>
    List<MenuModel>.from(json.decode(str).map((x) => MenuModel.fromJson(x)));

class MenuModel {
  final int? id;
  final String foodName;
  final String category;
  final double discountPercentage;
  final double price;
  final String available;

  final String? description;
  final String? photo;

  const MenuModel({
    this.id,
    required this.foodName,
    required this.category,
    this.discountPercentage = 0.0,
    required this.price,
    this.available = 'Y',
    this.description,
    this.photo,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) => MenuModel(
        id: json['id'] as int,
        foodName: json['food_name'] as String,
        category: json['category'] as String,
        discountPercentage: double.parse(json['discount_percentage']),
        price: double.parse(json['price']),
        available: json['available'] as String,
        description: json['description'] as String?,
        photo: json['photo'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'food_name': foodName,
        'category': category,
        'discount_percentage': discountPercentage,
        'price': price,
        'available': available,
        'description': description,
        'photo': photo,
      };
}
