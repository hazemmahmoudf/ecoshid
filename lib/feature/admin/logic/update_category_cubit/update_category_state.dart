part of 'update_category_cubit.dart';

@freezed
class UpdateCategoryState with _$UpdateCategoryState {
  const factory UpdateCategoryState.initial() = _Initial;

  const factory UpdateCategoryState.loading() = _Loading;

  const factory UpdateCategoryState.success(
    UpdateCategoryResponseBody category,
  ) = _Success;

  const factory UpdateCategoryState.error(String message) = _Error;
}
