// To parse this JSON data, do
//
//     final customerOrderModel = customerOrderModelFromJson(jsonString);

import 'dart:convert';

List<CustomerOrderModel> customerOrderModelFromJson(String str) =>
    List<CustomerOrderModel>.from(
        json.decode(str).map((x) => CustomerOrderModel.fromJson(x)));

String customerOrderModelToJson(List<CustomerOrderModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CustomerOrderModel {
  int id;
  int bId;
  int mId;
  int quantity;
  dynamic served;
  DateTime oTime;
  String rUsername;
  dynamic description;

  CustomerOrderModel({
    required this.id,
    required this.bId,
    required this.mId,
    required this.quantity,
    required this.served,
    required this.oTime,
    required this.rUsername,
    required this.description,
  });

  factory CustomerOrderModel.fromJson(Map<String, dynamic> json) =>
      CustomerOrderModel(
        id: json["id"],
        bId: json["b_id"],
        mId: json["m_id"],
        quantity: json["quantity"],
        served: json["served"],
        oTime: DateTime.parse(json["o_time"]),
        rUsername: json["r_username"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "b_id": bId,
        "m_id": mId,
        "quantity": quantity,
        "served": served,
        "o_time": oTime.toIso8601String(),
        "r_username": rUsername,
        "description": description,
      };
}
