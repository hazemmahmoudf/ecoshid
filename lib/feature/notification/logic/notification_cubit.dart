import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/repos/notification_repo.dart';
import 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepo _repo;

  NotificationCubit(this._repo) : super(const NotificationState.initial());

  Future<void> getMyNotifications() async {
    if (isClosed) return;

    emit(const NotificationState.loading());

    final result = await _repo.getMyNotifications();

    if (isClosed) return;

    result.when(
      success: (data) {
        emit(NotificationState.success(data.data?.notifications ?? []));
      },
      failure: (error) {
        emit(
          NotificationState.error(
            error.apiErrorModel.message ?? 'Failed to load notifications',
          ),
        );
      },
    );
  }

Future<void> markNotificationAsRead(String notificationId) async {
  if (isClosed) return;

  state.maybeWhen(
    success: (notifications) {
      final updatedNotifications = notifications.map((notification) {
        if (notification.id == notificationId) {
          return notification.copyWith(isRead: true);
        }
        return notification;
      }).toList();

      emit(NotificationState.success(updatedNotifications));
    },
    orElse: () {},
  );

  await _repo.markNotificationAsRead(notificationId);
}
  int getUnreadCount() {
    return state.maybeWhen(
      success: (notifications) =>
          notifications.where((n) => n.isRead == false).length,
      orElse: () => 0,
    );
  }
}
