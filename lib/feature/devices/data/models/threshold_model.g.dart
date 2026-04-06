// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'threshold_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ThresholdsModel _$ThresholdsModelFromJson(Map<String, dynamic> json) =>
    ThresholdsModel(
      maxVoltage: (json['maxVoltage'] as num).toInt(),
      minVoltage: (json['minVoltage'] as num).toInt(),
      maxCurrent: (json['maxCurrent'] as num).toInt(),
      minCurrent: (json['minCurrent'] as num).toInt(),
      maxPower: (json['maxPower'] as num).toInt(),
    );

Map<String, dynamic> _$ThresholdsModelToJson(ThresholdsModel instance) =>
    <String, dynamic>{
      'maxVoltage': instance.maxVoltage,
      'minVoltage': instance.minVoltage,
      'maxCurrent': instance.maxCurrent,
      'minCurrent': instance.minCurrent,
      'maxPower': instance.maxPower,
    };
