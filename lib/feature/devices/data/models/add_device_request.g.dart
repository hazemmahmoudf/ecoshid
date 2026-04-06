// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_device_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddDeviceRequest _$AddDeviceRequestFromJson(Map<String, dynamic> json) =>
    AddDeviceRequest(
      name: json['name'] as String,
      description: json['description'] as String,
      categoryId: json['categoryId'] as String,
      locationId: json['location'] as String,
      thresholds: ThresholdsModel.fromJson(
        json['thresholds'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$AddDeviceRequestToJson(AddDeviceRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categoryId': instance.categoryId,
      'location': instance.locationId,
      'thresholds': instance.thresholds,
    };
