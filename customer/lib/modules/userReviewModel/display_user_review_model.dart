// To parse this JSON data, do
//
//     final userHotelReviewModel = userHotelReviewModelFromJson(jsonString);

import 'dart:convert';

List<UserHotelReviewModel> userHotelReviewModelFromJson(String str) =>
    List<UserHotelReviewModel>.from(
        json.decode(str).map((x) => UserHotelReviewModel.fromJson(x)));

String userHotelReviewModelToJson(List<UserHotelReviewModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserHotelReviewModel {
  int id;
  String rUsername;
  String review;
  String rating;
  String cUsername;
  String reviewTime;
  UserHotelReviewModel({
    required this.id,
    required this.rUsername,
    required this.review,
    required this.rating,
    required this.cUsername,
    required this.reviewTime,
  });

  factory UserHotelReviewModel.fromJson(Map<String, dynamic> json) =>
      UserHotelReviewModel(
          id: json["id"],
          rUsername: json["r_username"],
          review: json["review"],
          rating: json["rating"],
          cUsername: json["c_username"],
          reviewTime: json['review_time']);

  Map<String, dynamic> toJson() => {
        "id": id,
        "r_username": rUsername,
        "review": review,
        "rating": rating,
        "c_username": cUsername,
      };
}
