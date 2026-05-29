// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_consumption_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeeklyConsumptionResponse _$WeeklyConsumptionResponseFromJson(
  Map<String, dynamic> json,
) => WeeklyConsumptionResponse(
  status: json['status'] as String?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : WeeklyConsumptionData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WeeklyConsumptionResponseToJson(
  WeeklyConsumptionResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

WeeklyConsumptionData _$WeeklyConsumptionDataFromJson(
  Map<String, dynamic> json,
) => WeeklyConsumptionData(
  month: json['month'] as String?,
  weeks: (json['weeks'] as List<dynamic>?)
      ?.map((e) => WeeklyConsumption.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WeeklyConsumptionDataToJson(
  WeeklyConsumptionData instance,
) => <String, dynamic>{
  'month': instance.month,
  'weeks': instance.weeks?.map((e) => e.toJson()).toList(),
};

WeeklyConsumption _$WeeklyConsumptionFromJson(Map<String, dynamic> json) =>
    WeeklyConsumption(
      week: (json['week'] as num?)?.toInt(),
      consumption: (json['consumption'] as num?)?.toDouble(),
      cost: (json['cost'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$WeeklyConsumptionToJson(WeeklyConsumption instance) =>
    <String, dynamic>{
      'week': instance.week,
      'consumption': instance.consumption,
      'cost': instance.cost,
    };
