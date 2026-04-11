// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanResponse _$PlanResponseFromJson(Map<String, dynamic> json) => PlanResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: PlanData.fromJson(json['data'] as Map<String, dynamic>),
  projection: Projection.fromJson(json['projection'] as Map<String, dynamic>),
  alerts: Alerts.fromJson(json['alerts'] as Map<String, dynamic>),
  recommendation: json['recommendation'] as String,
);

Map<String, dynamic> _$PlanResponseToJson(PlanResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data.toJson(),
      'projection': instance.projection.toJson(),
      'alerts': instance.alerts.toJson(),
      'recommendation': instance.recommendation,
    };
