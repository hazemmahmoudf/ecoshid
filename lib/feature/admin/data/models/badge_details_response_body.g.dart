// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'badge_details_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BadgeDetailsResponseBody _$BadgeDetailsResponseBodyFromJson(
  Map<String, dynamic> json,
) => BadgeDetailsResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: BadgeData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BadgeDetailsResponseBodyToJson(
  BadgeDetailsResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
