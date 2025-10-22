import 'package:json_annotation/json_annotation.dart';

part 'inventory_item_model.g.dart';

@JsonSerializable()
class InventoryItemModel {
  final String id;
  final String sku;
  final String batch;
  final DateTime expiry;
  final int quantity;
  final String location;
  final DateTime createdAt;

  const InventoryItemModel({
    required this.id,
    required this.sku,
    required this.batch,
    required this.expiry,
    required this.quantity,
    required this.location,
    required this.createdAt,
  });

  factory InventoryItemModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryItemModelToJson(this);

  bool get isNearExpiry {
    final now = DateTime.now();
    final difference = expiry.difference(now).inDays;
    return difference < 30 && difference >= 0;
  }

  bool get isExpired {
    final now = DateTime.now();
    return expiry.isBefore(now);
  }

  InventoryItemModel copyWith({
    String? id,
    String? sku,
    String? batch,
    DateTime? expiry,
    int? quantity,
    String? location,
    DateTime? createdAt,
  }) {
    return InventoryItemModel(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      batch: batch ?? this.batch,
      expiry: expiry ?? this.expiry,
      quantity: quantity ?? this.quantity,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}