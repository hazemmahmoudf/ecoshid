// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_health_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceHealthData _$DeviceHealthDataFromJson(Map<String, dynamic> json) =>
    DeviceHealthData(
      device: DeviceModel.fromJson(json['device'] as Map<String, dynamic>),
      health: HealthModel.fromJson(json['health'] as Map<String, dynamic>),
      analyzeReadings: (json['analyzeReadings'] as List<dynamic>)
          .map((e) => AnalyzeReadingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      recommendation: json['recommendation'] as String,
    );

Map<String, dynamic> _$DeviceHealthDataToJson(DeviceHealthData instance) =>
    <String, dynamic>{
      'device': instance.device,
      'health': instance.health,
      'analyzeReadings': instance.analyzeReadings,
      'recommendation': instance.recommendation,
    };
