// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_device_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateDeviceRequest _$UpdateDeviceRequestFromJson(Map<String, dynamic> json) =>
    UpdateDeviceRequest(
      name: json['name'] as String?,
      description: json['description'] as String?,
      categoryId: json['categoryId'] as String?,
      locationId: json['location'] as String?,
      thresholds: json['thresholds'] == null
          ? null
          : ThresholdsModel.fromJson(
              json['thresholds'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$UpdateDeviceRequestToJson(
  UpdateDeviceRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'description': ?instance.description,
  'categoryId': ?instance.categoryId,
  'location': ?instance.locationId,
  'thresholds': ?instance.thresholds,
};
