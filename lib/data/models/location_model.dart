import 'package:json_annotation/json_annotation.dart';

part 'location_model.g.dart';

@JsonSerializable()
class LocationModel {
  final String id;
  final String label;
  final int capacity;
  @JsonKey(name: 'current_load')
  final int currentLoad;

  const LocationModel({
    required this.id,
    required this.label,
    required this.capacity,
    required this.currentLoad,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);

  bool get isFull => currentLoad >= capacity;
  double get utilizationPercentage => (currentLoad / capacity) * 100;
}