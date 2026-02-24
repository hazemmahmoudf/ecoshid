// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) => DeviceModel(
  id: json['_id'] as String,
  deviceId: json['deviceId'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  categoryId: json['categoryId'] as String,
  userId: json['userId'] as String,
  status: json['status'] as String,
  location: json['location'] as String,
  isOnline: json['isOnline'] as bool,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  thresholds: Thresholds.fromJson(json['thresholds'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DeviceModelToJson(DeviceModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'deviceId': instance.deviceId,
      'name': instance.name,
      'description': instance.description,
      'categoryId': instance.categoryId,
      'userId': instance.userId,
      'status': instance.status,
      'location': instance.location,
      'isOnline': instance.isOnline,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'thresholds': instance.thresholds,
    };

Thresholds _$ThresholdsFromJson(Map<String, dynamic> json) => Thresholds(
  maxVoltage: (json['maxVoltage'] as num).toInt(),
  minVoltage: (json['minVoltage'] as num).toInt(),
  maxCurrent: (json['maxCurrent'] as num).toInt(),
  minCurrent: (json['minCurrent'] as num).toInt(),
  maxPower: (json['maxPower'] as num).toInt(),
);

Map<String, dynamic> _$ThresholdsToJson(Thresholds instance) =>
    <String, dynamic>{
      'maxVoltage': instance.maxVoltage,
      'minVoltage': instance.minVoltage,
      'maxCurrent': instance.maxCurrent,
      'minCurrent': instance.minCurrent,
      'maxPower': instance.maxPower,
    };

DevicesResponse _$DevicesResponseFromJson(Map<String, dynamic> json) =>
    DevicesResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>)
          .map((e) => DeviceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DevicesResponseToJson(DevicesResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AddDeviceResponse _$AddDeviceResponseFromJson(Map<String, dynamic> json) =>
    AddDeviceResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: DeviceData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddDeviceResponseToJson(AddDeviceResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DeviceData _$DeviceDataFromJson(Map<String, dynamic> json) => DeviceData(
  deviceId: json['deviceId'] as String,
  apiKey: json['apiKey'] as String,
);

Map<String, dynamic> _$DeviceDataToJson(DeviceData instance) =>
    <String, dynamic>{'deviceId': instance.deviceId, 'apiKey': instance.apiKey};
