import 'package:json_annotation/json_annotation.dart';

part 'temperature_model.g.dart';

@JsonSerializable()
class TemperatureModel {
  @JsonKey(name: 'room_id')
  final String roomId;
  final double temperature;
  final String timestamp;

  const TemperatureModel({
    required this.roomId,
    required this.temperature,
    required this.timestamp,
  });

  factory TemperatureModel.fromJson(Map<String, dynamic> json) =>
      _$TemperatureModelFromJson(json);

  Map<String, dynamic> toJson() => _$TemperatureModelToJson(this);

  bool get isOutOfSafeRange => temperature < -20.0 || temperature > -16.0;
}