// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_location_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddLocationResponseBody _$AddLocationResponseBodyFromJson(
  Map<String, dynamic> json,
) => AddLocationResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: LocationData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AddLocationResponseBodyToJson(
  AddLocationResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data.toJson(),
};
