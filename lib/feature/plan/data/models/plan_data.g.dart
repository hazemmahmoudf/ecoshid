// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanData _$PlanDataFromJson(Map<String, dynamic> json) => PlanData(
  id: json['_id'] as String,
  month: json['month'] as String,
  maxKwh: (json['max_kwh'] as num).toDouble(),
  maxCost: (json['max_cost'] as num).toDouble(),
  currentUsage: (json['current_usage'] as num).toDouble(),
  progress: (json['progress'] as num).toDouble(),
  status: json['status'] as String,
  isCompleted: json['isCompleted'] as bool,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  v: (json['__v'] as num).toInt(),
  userId: json['userId'] as String,
  currentCost: (json['current_cost'] as num).toDouble(),
);

Map<String, dynamic> _$PlanDataToJson(PlanData instance) => <String, dynamic>{
  '_id': instance.id,
  'month': instance.month,
  'max_kwh': instance.maxKwh,
  'max_cost': instance.maxCost,
  'current_usage': instance.currentUsage,
  'current_cost': instance.currentCost,
  'progress': instance.progress,
  'status': instance.status,
  'isCompleted': instance.isCompleted,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  '__v': instance.v,
  'userId': instance.userId,
};
