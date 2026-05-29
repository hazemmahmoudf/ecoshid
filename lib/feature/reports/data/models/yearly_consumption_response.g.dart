// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'yearly_consumption_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

YearlyConsumptionResponse _$YearlyConsumptionResponseFromJson(
  Map<String, dynamic> json,
) => YearlyConsumptionResponse(
  status: json['status'] as String?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : YearlyConsumptionData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$YearlyConsumptionResponseToJson(
  YearlyConsumptionResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

YearlyConsumptionData _$YearlyConsumptionDataFromJson(
  Map<String, dynamic> json,
) => YearlyConsumptionData(
  years: (json['years'] as List<dynamic>?)
      ?.map((e) => YearlyConsumption.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$YearlyConsumptionDataToJson(
  YearlyConsumptionData instance,
) => <String, dynamic>{
  'years': instance.years?.map((e) => e.toJson()).toList(),
};

YearlyConsumption _$YearlyConsumptionFromJson(Map<String, dynamic> json) =>
    YearlyConsumption(
      year: (json['year'] as num?)?.toInt(),
      consumption: (json['consumption'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$YearlyConsumptionToJson(YearlyConsumption instance) =>
    <String, dynamic>{
      'year': instance.year,
      'consumption': instance.consumption,
    };
