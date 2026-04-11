// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanProgress _$PlanProgressFromJson(Map<String, dynamic> json) => PlanProgress(
  percentage: json['percentage'] as num? ?? 0,
  status: json['status'] as String? ?? 'No Plan',
);

Map<String, dynamic> _$PlanProgressToJson(PlanProgress instance) =>
    <String, dynamic>{
      'percentage': instance.percentage,
      'status': instance.status,
    };
