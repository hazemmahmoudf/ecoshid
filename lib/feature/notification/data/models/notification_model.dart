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

NotificationModel copyWith({
  bool? isRead,
}) {
  return NotificationModel(
    id: id,
    userId: userId,
    type: type,
    title: title,
    body: body,
    isRead: isRead ?? this.isRead,
    sentAt: sentAt,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}