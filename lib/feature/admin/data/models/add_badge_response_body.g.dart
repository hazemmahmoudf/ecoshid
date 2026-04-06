// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_badge_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddBadgeResponseBody _$AddBadgeResponseBodyFromJson(
  Map<String, dynamic> json,
) => AddBadgeResponseBody(
  status: json['status'] as String,
  message: json['message'] as String,
  data: BadgeData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AddBadgeResponseBodyToJson(
  AddBadgeResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data.toJson(),
};
