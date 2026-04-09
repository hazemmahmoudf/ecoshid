// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceDetailsResponse _$DeviceDetailsResponseFromJson(
  Map<String, dynamic> json,
) => DeviceDetailsResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: json['data'] == null
      ? null
      : DeviceModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DeviceDetailsResponseToJson(
  DeviceDetailsResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
