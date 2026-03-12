// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locations_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationsResponseBody _$LocationsResponseBodyFromJson(
  Map<String, dynamic> json,
) => LocationsResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  totalElements: (json['totalElements'] as num).toInt(),
  data: (json['data'] as List<dynamic>)
      .map((e) => LocationData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$LocationsResponseBodyToJson(
  LocationsResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'totalElements': instance.totalElements,
  'data': instance.data.map((e) => e.toJson()).toList(),
};
