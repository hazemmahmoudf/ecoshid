// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usage.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Usage _$UsageFromJson(Map<String, dynamic> json) => Usage(
  total: (json['total'] as num).toDouble(),
  cost: (json['cost'] as num).toDouble(),
);

Map<String, dynamic> _$UsageToJson(Usage instance) => <String, dynamic>{
  'total': instance.total,
  'cost': instance.cost,
};
