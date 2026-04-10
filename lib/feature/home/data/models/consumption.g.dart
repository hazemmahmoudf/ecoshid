// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumption.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Consumption _$ConsumptionFromJson(Map<String, dynamic> json) => Consumption(
  today: Usage.fromJson(json['today'] as Map<String, dynamic>),
  month: Usage.fromJson(json['month'] as Map<String, dynamic>),
  planLimit: PlanLimit.fromJson(json['planLimit'] as Map<String, dynamic>),
  planProgress: PlanProgress.fromJson(
    json['planProgress'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ConsumptionToJson(Consumption instance) =>
    <String, dynamic>{
      'today': instance.today.toJson(),
      'month': instance.month.toJson(),
      'planLimit': instance.planLimit.toJson(),
      'planProgress': instance.planProgress.toJson(),
    };
