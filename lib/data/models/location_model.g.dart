// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      id: json['id'] as String,
      label: json['label'] as String,
      capacity: (json['capacity'] as num).toInt(),
      currentLoad: (json['current_load'] as num).toInt(),
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'capacity': instance.capacity,
      'current_load': instance.currentLoad,
    };
