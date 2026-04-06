part of 'add_location_cubit.dart';

@freezed
class AddLocationState with _$AddLocationState {
  const factory AddLocationState.initial() = _Initial;

  const factory AddLocationState.loading() = _Loading;

  const factory AddLocationState.success(AddLocationResponseBody response) =
      _Success;

  const factory AddLocationState.error(String message) = _Error;
}
