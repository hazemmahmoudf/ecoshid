// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Projection _$ProjectionFromJson(Map<String, dynamic> json) => Projection(
  dailyAverage: (json['dailyAverage'] as num).toDouble(),
  projectedTotal: (json['projectedTotal'] as num).toDouble(),
  willExceedLimit: json['willExceedLimit'] as bool,
  projectedOverage: (json['projectedOverage'] as num).toDouble(),
);

Map<String, dynamic> _$ProjectionToJson(Projection instance) =>
    <String, dynamic>{
      'dailyAverage': instance.dailyAverage,
      'projectedTotal': instance.projectedTotal,
      'willExceedLimit': instance.willExceedLimit,
      'projectedOverage': instance.projectedOverage,
    };
