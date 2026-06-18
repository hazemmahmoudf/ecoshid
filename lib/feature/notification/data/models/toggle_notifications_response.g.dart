// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'toggle_notifications_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ToggleNotificationsResponse _$ToggleNotificationsResponseFromJson(
  Map<String, dynamic> json,
) => ToggleNotificationsResponse(
  status: json['status'] as String?,
  message: json['message'] as String?,
  notificationEnabled: json['notificationEnabled'] as bool?,
);

Map<String, dynamic> _$ToggleNotificationsResponseToJson(
  ToggleNotificationsResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'notificationEnabled': instance.notificationEnabled,
};
