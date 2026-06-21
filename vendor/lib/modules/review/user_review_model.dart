// To parse this JSON data, do
//
//     final userReviewModel = userReviewModelFromJson(jsonString);

import 'dart:convert';

List<UserReviewModel> userReviewModelFromJson(String str) =>
    List<UserReviewModel>.from(
        json.decode(str).map((x) => UserReviewModel.fromJson(x)));

String userReviewModelToJson(List<UserReviewModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserReviewModel {
  int id;
  String rUsername;
  String review;
  String rating;
  String cUsername;
  String timeStamp;

  UserReviewModel(
      {required this.id,
      required this.rUsername,
      required this.review,
      required this.rating,
      required this.cUsername,
      required this.timeStamp});

  factory UserReviewModel.fromJson(Map<String, dynamic> json) =>
      UserReviewModel(
          id: json["id"],
          rUsername: json["r_username"],
          review: json["review"],
          rating: json["rating"],
          cUsername: json["c_username"],
          timeStamp: json['review_time']);

  Map<String, dynamic> toJson() => {
        "id": id,
        "r_username": rUsername,
        "review": review,
        "rating": rating,
        "c_username": cUsername,
      };
}
