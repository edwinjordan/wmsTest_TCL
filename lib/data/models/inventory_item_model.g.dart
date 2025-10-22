// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryItemModel _$InventoryItemModelFromJson(Map<String, dynamic> json) =>
    InventoryItemModel(
      id: json['id'] as String,
      sku: json['sku'] as String,
      batch: json['batch'] as String,
      expiry: DateTime.parse(json['expiry'] as String),
      quantity: (json['quantity'] as num).toInt(),
      location: json['location'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$InventoryItemModelToJson(InventoryItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sku': instance.sku,
      'batch': instance.batch,
      'expiry': instance.expiry.toIso8601String(),
      'quantity': instance.quantity,
      'location': instance.location,
      'createdAt': instance.createdAt.toIso8601String(),
    };
