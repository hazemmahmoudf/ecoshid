import 'notification_model.dart';
import 'package:json_annotation/json_annotation.dart';

import 'pagination_model.dart';

part 'notification_data.g.dart';

@JsonSerializable()
class NotificationsData {
  final List<NotificationModel>? notifications;
  final PaginationModel? pagination;

  NotificationsData({
    this.notifications,
    this.pagination,
  });

  factory NotificationsData.fromJson(Map<String, dynamic> json) =>
      _$NotificationsDataFromJson(json);
}
