// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_limit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanLimit _$PlanLimitFromJson(Map<String, dynamic> json) => PlanLimit(
  maxKwh: (json['maxKwh'] as num).toDouble(),
  maxCost: (json['maxCost'] as num).toDouble(),
  currentUsage: (json['currentUsage'] as num).toDouble(),
  remainingKwh: (json['remainingKwh'] as num).toDouble(),
  remainingCost: (json['remainingCost'] as num).toDouble(),
);

Map<String, dynamic> _$PlanLimitToJson(PlanLimit instance) => <String, dynamic>{
  'maxKwh': instance.maxKwh,
  'maxCost': instance.maxCost,
  'currentUsage': instance.currentUsage,
  'remainingKwh': instance.remainingKwh,
  'remainingCost': instance.remainingCost,
};
