// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) => _DeviceModel(
  id: json['_id'] as String? ?? '',
  deviceId: json['deviceId'] as String? ?? '',
  name: json['name'] as String? ?? '',
  description: json['description'] as String? ?? '',
  status: json['status'] as String? ?? 'OFF',
  isOnline: json['isOnline'] as bool? ?? false,
  userId: json['userId'] as String? ?? '',
  createdAt: json['createdAt'] as String? ?? '',
  updatedAt: json['updatedAt'] as String? ?? '',
  location: _locationFromJson(json['location']),
  category: _categoryFromJson(json['categoryId']),
  lastReading: _lastReadingFromJson(json['lastReading']),
  thresholds: _thresholdFromJson(json['thresholds']),
);

Map<String, dynamic> _$DeviceModelToJson(_DeviceModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'deviceId': instance.deviceId,
      'name': instance.name,
      'description': instance.description,
      'status': instance.status,
      'isOnline': instance.isOnline,
      'userId': instance.userId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'location': instance.location,
      'categoryId': instance.category,
      'lastReading': instance.lastReading,
      'thresholds': instance.thresholds,
    };
