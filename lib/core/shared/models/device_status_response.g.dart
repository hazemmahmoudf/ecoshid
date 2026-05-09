// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceStatusResponse _$DeviceStatusResponseFromJson(
  Map<String, dynamic> json,
) => DeviceStatusResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: DeviceModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DeviceStatusResponseToJson(
  DeviceStatusResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data.toJson(),
};
