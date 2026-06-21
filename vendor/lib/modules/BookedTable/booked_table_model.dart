// To parse this JSON data, do
//
//     final bookedTableModel = bookedTableModelFromJson(jsonString);

import 'dart:convert';

List<BookedTableModel> bookedTableModelFromJson(String str) =>
    List<BookedTableModel>.from(
        json.decode(str).map((x) => BookedTableModel.fromJson(x)));

String bookedTableModelToJson(List<BookedTableModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class BookedTableModel {
  int id;
  String rUsername;
  int tId;
  String cUsername;
  dynamic facility;
  DateTime bTime;

  BookedTableModel({
    required this.id,
    required this.rUsername,
    required this.tId,
    required this.cUsername,
    required this.facility,
    required this.bTime,
  });

  factory BookedTableModel.fromJson(Map<String, dynamic> json) =>
      BookedTableModel(
        id: json["id"],
        rUsername: json["r_username"],
        tId: json["t_id"],
        cUsername: json["c_username"],
        facility: json["facility"],
        bTime: DateTime.parse(json["b_time"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "r_username": rUsername,
        "t_id": tId,
        "c_username": cUsername,
        "facility": facility,
        "b_time": bTime.toIso8601String(),
      };
}
