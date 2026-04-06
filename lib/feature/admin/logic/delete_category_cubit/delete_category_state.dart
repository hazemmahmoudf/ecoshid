part of 'delete_category_cubit.dart';

@freezed
class DeleteCategoryState with _$DeleteCategoryState {
  const factory DeleteCategoryState.initial() = _Initial;

  const factory DeleteCategoryState.loading() = _Loading;

  const factory DeleteCategoryState.success(DefaultResponse response) = _Success;

  const factory DeleteCategoryState.error(String message) = _Error;
}
