// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_details_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationDetailsResponseBody _$LocationDetailsResponseBodyFromJson(
  Map<String, dynamic> json,
) => LocationDetailsResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: LocationData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LocationDetailsResponseBodyToJson(
  LocationDetailsResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
