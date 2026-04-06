part of 'badges_cubit.dart';

@freezed
class BadgesState with _$BadgesState {
  const factory BadgesState.initial() = _Initial;

  const factory BadgesState.loading() = _Loading;

  const factory BadgesState.success(List<BadgeData> badges) = _Success;

  const factory BadgesState.error(String message) = _Error;
}
