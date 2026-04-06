part of 'delete_location_cubit.dart';

@freezed
class DeleteLocationState with _$DeleteLocationState {
  const factory DeleteLocationState.initial() = _Initial;

  const factory DeleteLocationState.loading() = _Loading;

  const factory DeleteLocationState.success(DefaultResponse response) =
      _Success;

  const factory DeleteLocationState.error(String message) = _Error;
}
