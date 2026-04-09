import 'package:json_annotation/json_annotation.dart';

part 'device_recommendation_model.g.dart';

@JsonSerializable()
class DeviceRecommendationModel {
  final String deviceId;
  final String month;
  final String recommendation;

  DeviceRecommendationModel({
    required this.deviceId,
    required this.month,
    required this.recommendation,
  });

  factory DeviceRecommendationModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceRecommendationModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DeviceRecommendationModelToJson(this);
}