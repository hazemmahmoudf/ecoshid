import 'package:json_annotation/json_annotation.dart';

import '../../../../core/shared/models/last_reading_model.dart';

part 'health_model.g.dart';

@JsonSerializable()
class HealthModel {
  @JsonKey(name: 'ReadingsStatus', defaultValue: 'unknown')
  final String readingsStatus;
  
  @JsonKey(defaultValue: 'No status message available')
  final String message;
  
  @JsonKey(defaultValue: false)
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

  Map<String, dynamic> toJson() => _$HealthModelToJson(this);
}
