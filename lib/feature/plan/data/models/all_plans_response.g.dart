// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_plans_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllPlansResponse _$AllPlansResponseFromJson(Map<String, dynamic> json) =>
    AllPlansResponse(
      status: json['status'] as String,
      msg: json['msg'] as String,
      plansCount: (json['plansCount'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) => PlanData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllPlansResponseToJson(AllPlansResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'msg': instance.msg,
      'plansCount': instance.plansCount,
      'data': instance.data.map((e) => e.toJson()).toList(),
    };
