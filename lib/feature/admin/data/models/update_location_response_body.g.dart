// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_location_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateLocationResponseBody _$UpdateLocationResponseBodyFromJson(
  Map<String, dynamic> json,
) => UpdateLocationResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: LocationData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UpdateLocationResponseBodyToJson(
  UpdateLocationResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
