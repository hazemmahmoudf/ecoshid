// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_device_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateDeviceResponse _$UpdateDeviceResponseFromJson(
  Map<String, dynamic> json,
) => UpdateDeviceResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: DeviceModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UpdateDeviceResponseToJson(
  UpdateDeviceResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data.toJson(),
};
