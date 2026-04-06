// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_badge_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateBadgeResponseBody _$UpdateBadgeResponseBodyFromJson(
  Map<String, dynamic> json,
) => UpdateBadgeResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: BadgeData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UpdateBadgeResponseBodyToJson(
  UpdateBadgeResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
