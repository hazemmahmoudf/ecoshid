// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'threshold_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ThresholdsModel _$ThresholdsModelFromJson(Map<String, dynamic> json) =>
    ThresholdsModel(
      maxVoltage: json['maxVoltage'] as num? ?? 0,
      minVoltage: json['minVoltage'] as num? ?? 0,
      maxCurrent: json['maxCurrent'] as num? ?? 0,
      minCurrent: json['minCurrent'] as num? ?? 0,
      maxPower: json['maxPower'] as num? ?? 0,
    );

Map<String, dynamic> _$ThresholdsModelToJson(ThresholdsModel instance) =>
    <String, dynamic>{
      'maxVoltage': instance.maxVoltage,
      'minVoltage': instance.minVoltage,
      'maxCurrent': instance.maxCurrent,
      'minCurrent': instance.minCurrent,
      'maxPower': instance.maxPower,
    };
