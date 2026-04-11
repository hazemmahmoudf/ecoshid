// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usage.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Usage _$UsageFromJson(Map<String, dynamic> json) =>
    Usage(total: json['total'] as num? ?? 0, cost: json['cost'] as num? ?? 0);

Map<String, dynamic> _$UsageToJson(Usage instance) => <String, dynamic>{
  'total': instance.total,
  'cost': instance.cost,
};
