// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_plan_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddPlanRequest _$AddPlanRequestFromJson(Map<String, dynamic> json) =>
    AddPlanRequest(
      maxCost: json['max_cost'] as String?,
      maxKwh: json['max_kwh'] as String?,
      date: json['date'] as String,
    );

Map<String, dynamic> _$AddPlanRequestToJson(AddPlanRequest instance) =>
    <String, dynamic>{
      'max_cost': ?instance.maxCost,
      'max_kwh': ?instance.maxKwh,
      'date': instance.date,
    };
