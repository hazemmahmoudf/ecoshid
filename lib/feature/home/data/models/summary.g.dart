// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Summary _$SummaryFromJson(Map<String, dynamic> json) => Summary(
  totalDevices: (json['totalDevices'] as num).toInt(),
  onlineDevices: (json['onlineDevices'] as num).toInt(),
  offlineDevices: (json['offlineDevices'] as num).toInt(),
  month: json['month'] as String,
  today: (json['today'] as num).toInt(),
);

Map<String, dynamic> _$SummaryToJson(Summary instance) => <String, dynamic>{
  'totalDevices': instance.totalDevices,
  'onlineDevices': instance.onlineDevices,
  'offlineDevices': instance.offlineDevices,
  'month': instance.month,
  'today': instance.today,
};
