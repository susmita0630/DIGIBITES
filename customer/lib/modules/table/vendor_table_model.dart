import 'dart:convert';

List<FoodTableModel> foodTableModelsFromJson(String str) =>
    List<FoodTableModel>.from(
        json.decode(str).map((x) => FoodTableModel.fromJson(x)));

class FoodTableModel {
  final int? id;
  final String tName;
  final String type;
  final String? qrCode;
  final int capacity;

  const FoodTableModel(
      {this.id,
      required this.tName,
      this.type = 'steel chair',
      required this.capacity,
      this.qrCode});

  factory FoodTableModel.fromJson(Map<String, dynamic> json) => FoodTableModel(
      id: json['id'] as int,
      tName: json['t_name'] as String,
      type: json['type'] as String? ?? 'steel chair',
      capacity: json['capacity'] as int,
      qrCode: json['qr_code'] as String);

  Map<String, dynamic> toJson() => {
        't_name': tName,
        'type': type,
        'capacity': capacity,
      };
}
