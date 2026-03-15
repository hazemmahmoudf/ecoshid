part of 'delete_badge_cubit.dart';

@freezed
class DeleteBadgeState with _$DeleteBadgeState {
  const factory DeleteBadgeState.initial() = _Initial;

  const factory DeleteBadgeState.loading() = _Loading;

  const factory DeleteBadgeState.success(DefaultResponse response) = _Success;

  const factory DeleteBadgeState.error(String message) = _Error;
}
