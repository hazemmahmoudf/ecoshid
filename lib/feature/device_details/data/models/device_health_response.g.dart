// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_health_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceHealthResponse _$DeviceHealthResponseFromJson(
  Map<String, dynamic> json,
) => DeviceHealthResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: DeviceHealthData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DeviceHealthResponseToJson(
  DeviceHealthResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
