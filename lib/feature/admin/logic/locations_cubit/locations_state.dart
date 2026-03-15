part of 'locations_cubit.dart';

@freezed
class LocationsState with _$LocationsState {
  const factory LocationsState.initial() = _Initial;

  const factory LocationsState.loading() = _Loading;

  const factory LocationsState.success(List<LocationData> locations) =
      _Success;

  const factory LocationsState.error(String message) = _Error;
}
