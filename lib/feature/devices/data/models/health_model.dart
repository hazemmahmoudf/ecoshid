import 'package:freezed_annotation/freezed_annotation.dart';

import 'last_reading_model.dart';
part 'health_model.g.dart';
@JsonSerializable()
class HealthModel {
  @JsonKey(name: 'ReadingsStatus')
  final String readingsStatus;
  final String message;
  final bool isOnline;
  final LastReadingModel? lastReading;

  HealthModel({
    required this.readingsStatus,
    required this.message,
    required this.isOnline,
    this.lastReading,
  });

  factory HealthModel.fromJson(Map<String, dynamic> json) =>
      _$HealthModelFromJson(json);
}