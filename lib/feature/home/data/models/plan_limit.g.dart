// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_limit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanLimit _$PlanLimitFromJson(Map<String, dynamic> json) => PlanLimit(
  maxKwh: json['maxKwh'] as num? ?? 0,
  maxCost: json['maxCost'] as num? ?? 0,
  currentUsage: json['currentUsage'] as num? ?? 0,
  currentCost: json['currentCost'] as num? ?? 0,
  remainingKwh: json['remainingKwh'] as num? ?? 0,
  remainingCost: json['remainingCost'] as num? ?? 0,
);

Map<String, dynamic> _$PlanLimitToJson(PlanLimit instance) => <String, dynamic>{
  'maxKwh': instance.maxKwh,
  'maxCost': instance.maxCost,
  'currentUsage': instance.currentUsage,
  'currentCost': instance.currentCost,
  'remainingKwh': instance.remainingKwh,
  'remainingCost': instance.remainingCost,
};
