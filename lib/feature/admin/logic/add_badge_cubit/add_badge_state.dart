part of 'add_badge_cubit.dart';

@freezed
class AddBadgeState with _$AddBadgeState {
  const factory AddBadgeState.initial() = _Initial;

  const factory AddBadgeState.loading() = _Loading;

  const factory AddBadgeState.success(AddBadgeResponseBody badge) = _Success;

  const factory AddBadgeState.error(String message) = _Error;
}
