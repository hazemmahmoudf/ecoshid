// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_consumption_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthlyConsumptionResponse _$MonthlyConsumptionResponseFromJson(
  Map<String, dynamic> json,
) => MonthlyConsumptionResponse(
  status: json['status'] as String?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : MonthlyConsumptionData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MonthlyConsumptionResponseToJson(
  MonthlyConsumptionResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

MonthlyConsumptionData _$MonthlyConsumptionDataFromJson(
  Map<String, dynamic> json,
) => MonthlyConsumptionData(
  year: json['year'] as String?,
  months: (json['months'] as List<dynamic>?)
      ?.map((e) => MonthlyConsumption.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MonthlyConsumptionDataToJson(
  MonthlyConsumptionData instance,
) => <String, dynamic>{
  'year': instance.year,
  'months': instance.months?.map((e) => e.toJson()).toList(),
};

MonthlyConsumption _$MonthlyConsumptionFromJson(Map<String, dynamic> json) =>
    MonthlyConsumption(
      month: json['month'] as String?,
      consumption: (json['consumption'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$MonthlyConsumptionToJson(MonthlyConsumption instance) =>
    <String, dynamic>{
      'month': instance.month,
      'consumption': instance.consumption,
    };
