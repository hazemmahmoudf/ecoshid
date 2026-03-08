// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_device_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddDeviceResponse _$AddDeviceResponseFromJson(Map<String, dynamic> json) =>
    AddDeviceResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      data: AddDeviceData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddDeviceResponseToJson(AddDeviceResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AddDeviceData _$AddDeviceDataFromJson(Map<String, dynamic> json) =>
    AddDeviceData(
      deviceId: json['deviceId'] as String,
      apiKey: json['apiKey'] as String,
    );

Map<String, dynamic> _$AddDeviceDataToJson(AddDeviceData instance) =>
    <String, dynamic>{'deviceId': instance.deviceId, 'apiKey': instance.apiKey};
