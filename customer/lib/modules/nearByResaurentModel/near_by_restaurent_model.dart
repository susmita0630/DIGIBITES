// To parse this JSON data, do
//
//     final nearByRestaurnentModel = nearByRestaurnentModelFromJson(jsonString);

import 'dart:convert';

List<NearByRestaurnentModel> nearByRestaurnentModelFromJson(String str) =>
    List<NearByRestaurnentModel>.from(
        json.decode(str).map((x) => NearByRestaurnentModel.fromJson(x)));

String nearByRestaurnentModelToJson(List<NearByRestaurnentModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class NearByRestaurnentModel {
  List<String> photo;
  String longitude;
  String latitude;
  String phoneNumber;
  String about;
  String username;
  int id;

  NearByRestaurnentModel({
    required this.photo,
    required this.longitude,
    required this.latitude,
    required this.phoneNumber,
    required this.about,
    required this.username,
    required this.id,
  });

  factory NearByRestaurnentModel.fromJson(Map<String, dynamic> json) =>
      NearByRestaurnentModel(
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
