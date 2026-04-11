// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alerts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Alerts _$AlertsFromJson(Map<String, dynamic> json) => Alerts(
  exceedingLimit: json['exceedingLimit'] as bool,
  nearLimit: json['nearLimit'] as bool,
  completedEarly: json['completedEarly'] as bool,
);

Map<String, dynamic> _$AlertsToJson(Alerts instance) => <String, dynamic>{
  'exceedingLimit': instance.exceedingLimit,
  'nearLimit': instance.nearLimit,
  'completedEarly': instance.completedEarly,
};
