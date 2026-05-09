// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_device_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteDeviceResponse _$DeleteDeviceResponseFromJson(
  Map<String, dynamic> json,
) => DeleteDeviceResponse(
  status: json['status'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$DeleteDeviceResponseToJson(
  DeleteDeviceResponse instance,
) => <String, dynamic>{'status': instance.status, 'message': instance.message};
