// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardData _$DashboardDataFromJson(Map<String, dynamic> json) =>
    DashboardData(
      summary: Summary.fromJson(json['summary'] as Map<String, dynamic>),
      consumption: Consumption.fromJson(
        json['consumption'] as Map<String, dynamic>,
      ),
      devices:
          (json['devices'] as List<dynamic>?)
              ?.map((e) => Device.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      timestamp: json['timestamp'] as String? ?? '',
    );

Map<String, dynamic> _$DashboardDataToJson(DashboardData instance) =>
    <String, dynamic>{
      'summary': instance.summary.toJson(),
      'consumption': instance.consumption.toJson(),
      'devices': instance.devices.map((e) => e.toJson()).toList(),
      'timestamp': instance.timestamp,
    };
