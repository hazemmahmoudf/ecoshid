// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_recommendation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceRecommendationModel _$DeviceRecommendationModelFromJson(
  Map<String, dynamic> json,
) => DeviceRecommendationModel(
  deviceId: json['deviceId'] as String,
  month: json['month'] as String,
  recommendation: json['recommendation'] as String,
);

Map<String, dynamic> _$DeviceRecommendationModelToJson(
  DeviceRecommendationModel instance,
) => <String, dynamic>{
  'deviceId': instance.deviceId,
  'month': instance.month,
  'recommendation': instance.recommendation,
};
