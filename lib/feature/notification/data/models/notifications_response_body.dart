import 'package:ecoshid/feature/notification/data/models/notification_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notifications_response_body.g.dart';

@JsonSerializable()
class NotificationsResponseBody {
  final String? status;
  final String? message;
  final NotificationsData? data;

  NotificationsResponseBody({
    this.status,
    this.message,
    this.data,
  });

  factory NotificationsResponseBody.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseBodyFromJson(json);
}