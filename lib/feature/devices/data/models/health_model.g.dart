// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthModel _$HealthModelFromJson(Map<String, dynamic> json) => HealthModel(
  readingsStatus: json['ReadingsStatus'] as String? ?? 'unknown',
  message: json['message'] as String? ?? 'No status message available',
  isOnline: json['isOnline'] as bool? ?? false,
  lastReading: json['lastReading'] == null
      ? null
      : LastReadingModel.fromJson(json['lastReading'] as Map<String, dynamic>),
);

Map<String, dynamic> _$HealthModelToJson(HealthModel instance) =>
    <String, dynamic>{
      'ReadingsStatus': instance.readingsStatus,
      'message': instance.message,
      'isOnline': instance.isOnline,
      'lastReading': instance.lastReading,
    };
