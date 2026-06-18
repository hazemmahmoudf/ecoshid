// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsResponseBody _$NotificationsResponseBodyFromJson(
  Map<String, dynamic> json,
) => NotificationsResponseBody(
  status: json['status'] as String?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NotificationsResponseBodyToJson(
  NotificationsResponseBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
