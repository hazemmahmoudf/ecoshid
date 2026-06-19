import 'package:freezed_annotation/freezed_annotation.dart';
import '../data/models/notification_model.dart';

part 'notification_state.freezed.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = _Initial;
  const factory NotificationState.loading() = Loading;
  const factory NotificationState.success(
    List<NotificationModel> notifications,
  ) = Success;
  const factory NotificationState.error(String error) = Error;
  const factory NotificationState.markingAsRead() = MarkingAsRead;
  const factory NotificationState.markedAsRead() = MarkedAsRead;
}
