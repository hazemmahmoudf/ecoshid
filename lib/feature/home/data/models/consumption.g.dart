// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumption.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Consumption _$ConsumptionFromJson(Map<String, dynamic> json) => Consumption(
  today: Consumption._usageFromJson(json['today']),
  month: Consumption._usageFromJson(json['month']),
  planLimit: Consumption._planLimitFromJson(json['planLimit']),
  planProgress: Consumption._planProgressFromJson(json['planProgress']),
);

Map<String, dynamic> _$ConsumptionToJson(Consumption instance) =>
    <String, dynamic>{
      'today': instance.today.toJson(),
      'month': instance.month.toJson(),
      'planLimit': instance.planLimit.toJson(),
      'planProgress': instance.planProgress.toJson(),
    };
