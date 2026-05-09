// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_health_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceHealthData _$DeviceHealthDataFromJson(Map<String, dynamic> json) =>
    DeviceHealthData(
      device: DeviceHealthData._deviceFromJson(json['device']),
      health: DeviceHealthData._healthFromJson(json['health']),
      analyzeReadings:
          (json['analyzeReadings'] as List<dynamic>?)
              ?.map(
                (e) => AnalyzeReadingModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
      recommendation:
          json['recommendation'] as String? ?? 'No recommendation available.',
    );

Map<String, dynamic> _$DeviceHealthDataToJson(DeviceHealthData instance) =>
    <String, dynamic>{
      'device': instance.device,
      'health': instance.health,
      'analyzeReadings': instance.analyzeReadings,
      'recommendation': instance.recommendation,
    };
