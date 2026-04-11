// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanRequestBody _$PlanRequestBodyFromJson(Map<String, dynamic> json) =>
    PlanRequestBody(
      maxCost: json['max_cost'] as String?,
      maxKwh: json['max_kwh'] as String?,
      date: json['date'] as String,
    );

Map<String, dynamic> _$PlanRequestBodyToJson(PlanRequestBody instance) =>
    <String, dynamic>{
      'max_cost': ?instance.maxCost,
      'max_kwh': ?instance.maxKwh,
      'date': instance.date,
    };
