part of 'update_badge_cubit.dart';

@freezed
class UpdateBadgeState with _$UpdateBadgeState {
  const factory UpdateBadgeState.initial() = _Initial;

  const factory UpdateBadgeState.loading() = _Loading;

  const factory UpdateBadgeState.success(UpdateBadgeResponseBody badge) =
      _Success;

  const factory UpdateBadgeState.error(String message) = _Error;
}
