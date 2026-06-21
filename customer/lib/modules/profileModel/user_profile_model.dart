// To parse this JSON data, do
//
//     final userProfileModel = userProfileModelFromJson(jsonString);

import 'dart:convert';

List<UserProfileModel> userProfileModelFromJson(String str) =>
    List<UserProfileModel>.from(
        json.decode(str).map((x) => UserProfileModel.fromJson(x)));

String userProfileModelToJson(List<UserProfileModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserProfileModel {
  List<String> photo;
  String longitude;
  String latitude;
  String phoneNumber;
  dynamic about;
  String username;
  int id;

  UserProfileModel({
    required this.photo,
    required this.longitude,
    required this.latitude,
    required this.phoneNumber,
    required this.about,
    required this.username,
    required this.id,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      UserProfileModel(
        photo: List<String>.from(json["photo"].map((x) => x)),
        longitude: json["longitude"],
        latitude: json["latitude"],
        phoneNumber: json["phone_number"],
        about: json["about"],
        username: json["username"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "photo": List<dynamic>.from(photo.map((x) => x)),
        "longitude": longitude,
        "latitude": latitude,
        "phone_number": phoneNumber,
        "about": about,
        "username": username,
        "id": id,
      };
}
