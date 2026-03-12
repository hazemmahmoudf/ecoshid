part of 'get_location_cubit.dart';

@freezed
class GetLocationState with _$GetLocationState {
  const factory GetLocationState.initial() = _Initial;

  const factory GetLocationState.loading() = _Loading;

  const factory GetLocationState.success(LocationData location) = _Success;

  const factory GetLocationState.error(String message) = _Error;
}
