part of 'get_badge_cubit.dart';

@freezed
class GetBadgeState with _$GetBadgeState {
  const factory GetBadgeState.initial() = _Initial;

  const factory GetBadgeState.loading() = _Loading;

  const factory GetBadgeState.success(BadgeData badge) = _Success;

  const factory GetBadgeState.error(String message) = _Error;
}
