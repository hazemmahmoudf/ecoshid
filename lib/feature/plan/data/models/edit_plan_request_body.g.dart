// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_plan_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditPlanRequestBody _$EditPlanRequestBodyFromJson(Map<String, dynamic> json) =>
    EditPlanRequestBody(
      maxCost: json['max_cost'] as String?,
      maxKwh: json['max_kwh'] as String?,
    );

Map<String, dynamic> _$EditPlanRequestBodyToJson(
  EditPlanRequestBody instance,
) => <String, dynamic>{
  'max_cost': ?instance.maxCost,
  'max_kwh': ?instance.maxKwh,
};
