// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'last_reading_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LastReadingModel _$LastReadingModelFromJson(Map<String, dynamic> json) =>
    LastReadingModel(
      timestamp: json['timestamp'] as String? ?? '',
      voltage: json['voltage'] as num? ?? 0,
      current: json['current'] as num? ?? 0,
      power: json['power'] as num? ?? 0,
      todayConsumption: json['todayConsumption'] as num? ?? 0,
      todayEstimatedCost: json['todayEstimatedCost'] as num? ?? 0,
    );

Map<String, dynamic> _$LastReadingModelToJson(LastReadingModel instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp,
      'voltage': instance.voltage,
      'current': instance.current,
      'power': instance.power,
      'todayConsumption': instance.todayConsumption,
      'todayEstimatedCost': instance.todayEstimatedCost,
    };
