import 'package:json_annotation/json_annotation.dart';

part 'notification_model.g.dart';

@JsonSerializable()
class NotificationModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? userId;
  final String? type;
  final String? title;
  final String? body;
  final bool? isRead;
  final String? sentAt;
  final String? createdAt;
  final String? updatedAt;

  NotificationModel({
    this.id,
    this.userId,
    this.type,
    this.title,
    this.body,
    this.isRead,
    this.sentAt,
    this.createdAt,
    this.updatedAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);
}
