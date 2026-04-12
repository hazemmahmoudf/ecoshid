// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) => DeviceModel(
  id: json['_id'] as String? ?? '',
  deviceId: json['deviceId'] as String? ?? '',
  name: json['name'] as String? ?? 'Unnamed Device',
  description: json['description'] as String? ?? '',
  category: DeviceModel._categoryFromJson(json['categoryId']),
  userId: json['userId'] as String? ?? '',
  status: json['status'] as String? ?? 'OFF',
  location: DeviceModel._locationFromJson(json['location']),
  isOnline: json['isOnline'] as bool? ?? false,
  createdAt: json['createdAt'] as String? ?? '',
  updatedAt: json['updatedAt'] as String? ?? '',
  thresholds: json['thresholds'] == null
      ? null
      : ThresholdsModel.fromJson(json['thresholds'] as Map<String, dynamic>),
  lastReading: json['lastReading'] == null
      ? null
      : LastReadingModel.fromJson(json['lastReading'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DeviceModelToJson(DeviceModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'deviceId': instance.deviceId,
      'name': instance.name,
      'description': instance.description,
      'categoryId': instance.category,
      'userId': instance.userId,
      'status': instance.status,
      'location': instance.location,
      'lastReading': instance.lastReading,
      'isOnline': instance.isOnline,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'thresholds': instance.thresholds,
    };
