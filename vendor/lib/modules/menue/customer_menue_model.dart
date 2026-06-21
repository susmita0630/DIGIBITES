// To parse this JSON data, do
//
//     final foodMenueModel = foodMenueModelFromJson(jsonString);

import 'dart:convert';

List<FoodMenueModel> foodMenueModelFromJson(String str) =>
    List<FoodMenueModel>.from(
        json.decode(str).map((x) => FoodMenueModel.fromJson(x)));

String foodMenueModelToJson(List<FoodMenueModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FoodMenueModel {
  int id;
  String foodName;
  String category;
  String discountPercentage;
  String price;
  String available;
  String rUsername;
  String description;
  dynamic photo;
  int count;

  FoodMenueModel({
    required this.id,
    required this.foodName,
    required this.category,
    required this.discountPercentage,
    required this.price,
    required this.available,
    required this.rUsername,
    required this.description,
    required this.photo,
    required this.count,
  });

  factory FoodMenueModel.fromJson(Map<String, dynamic> json) => FoodMenueModel(
        id: json["id"],
        foodName: json["food_name"],
        category: json["category"],
        discountPercentage: json["discount_percentage"],
        price: json["price"],
        available: json["available"],
        rUsername: json["r_username"],
        description: json["description"],
        photo: json["photo"],
        count: json["count"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "food_name": foodName,
        "category": category,
        "discount_percentage": discountPercentage,
        "price": price,
        "available": available,
        "r_username": rUsername,
        "description": description,
        "photo": photo,
        "count": count,
      };
}
