// To parse this JSON data, do
//
//     final adminApproveRequestModel = adminApproveRequestModelFromJson(jsonString);

import 'dart:convert';

List<AdminApproveRequestModel> adminApproveRequestModelFromJson(String str) =>
    List<AdminApproveRequestModel>.from(
        json.decode(str).map((x) => AdminApproveRequestModel.fromJson(x)));

String adminApproveRequestModelToJson(List<AdminApproveRequestModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AdminApproveRequestModel {
  List<String> photo;
  String longitude;
  String latitude;
  String phoneNumber;
  String about;
  String username;
  int id;
  String email;
  String password;
  String verified;

  AdminApproveRequestModel({
    required this.photo,
    required this.longitude,
    required this.latitude,
    required this.phoneNumber,
    required this.about,
    required this.username,
    required this.id,
    required this.email,
    required this.password,
    required this.verified,
  });

  factory AdminApproveRequestModel.fromJson(Map<String, dynamic> json) =>
      AdminApproveRequestModel(
        photo: json["photo"] != null
            ? List<String>.from(json["photo"].map((x) => x))
            : [],
        longitude: json["longitude"] ?? "",
        latitude: json["latitude"] ?? "",
        phoneNumber: json["phone_number"] ?? "",
        about: json["about"] ?? "",
        username: json["username"] ?? "",
        id: json["id"] ?? 0,
        email: json["email"] ?? "",
        password: json["password"] ?? "",
        verified: json["verified"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "photo": List<dynamic>.from(photo.map((x) => x)),
        "longitude": longitude,
        "latitude": latitude,
        "phone_number": phoneNumber,
        "about": about,
        "username": username,
        "id": id,
        "email": email,
        "password": password,
        "verified": verified,
      };
}
