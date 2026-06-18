import 'package:json_annotation/json_annotation.dart';
import 'notification_model.dart';

part 'notifications_response_body.g.dart';

@JsonSerializable()
class NotificationsResponseBody {
  final String? status;
  final String? message;
  final List<NotificationModel>? data;

  NotificationsResponseBody({this.status, this.message, this.data});

  factory NotificationsResponseBody.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsResponseBodyToJson(this);
}
