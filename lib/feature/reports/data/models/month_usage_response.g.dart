// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'month_usage_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthUsageResponse _$MonthUsageResponseFromJson(Map<String, dynamic> json) =>
    MonthUsageResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : MonthUsageData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MonthUsageResponseToJson(MonthUsageResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MonthUsageData _$MonthUsageDataFromJson(Map<String, dynamic> json) =>
    MonthUsageData(
      month: json['month'] as String?,
      consumedKwh: (json['consumedKwh'] as num?)?.toDouble(),
      maxKwh: (json['maxKwh'] as num?)?.toDouble(),
      usagePercent: (json['usagePercent'] as num?)?.toDouble(),
      cost: (json['cost'] as num?)?.toDouble(),
      remainingKwh: (json['remainingKwh'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$MonthUsageDataToJson(MonthUsageData instance) =>
    <String, dynamic>{
      'month': instance.month,
      'consumedKwh': instance.consumedKwh,
      'maxKwh': instance.maxKwh,
      'usagePercent': instance.usagePercent,
      'cost': instance.cost,
      'remainingKwh': instance.remainingKwh,
    };
