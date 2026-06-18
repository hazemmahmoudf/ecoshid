import 'package:json_annotation/json_annotation.dart';

part 'toggle_notifications_response.g.dart';

@JsonSerializable()
class ToggleNotificationsResponse {
  final String? status;
  final String? message;
  final bool? notificationEnabled;

  ToggleNotificationsResponse({
    this.status,
    this.message,
    this.notificationEnabled,
  });

  factory ToggleNotificationsResponse.fromJson(Map<String, dynamic> json) =>
      _$ToggleNotificationsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ToggleNotificationsResponseToJson(this);
}
