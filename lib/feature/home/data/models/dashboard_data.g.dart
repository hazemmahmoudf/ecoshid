// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardData _$DashboardDataFromJson(Map<String, dynamic> json) =>
    _DashboardData(
      summary: Summary.fromJson(json['summary'] as Map<String, dynamic>),
      consumption: Consumption.fromJson(
        json['consumption'] as Map<String, dynamic>,
      ),
      devices:
          (json['devices'] as List<dynamic>?)
              ?.map((e) => Device.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      timestamp: json['timestamp'] as String? ?? '',
    );

Map<String, dynamic> _$DashboardDataToJson(_DashboardData instance) =>
    <String, dynamic>{
      'summary': instance.summary,
      'consumption': instance.consumption,
      'devices': instance.devices,
      'timestamp': instance.timestamp,
    };
