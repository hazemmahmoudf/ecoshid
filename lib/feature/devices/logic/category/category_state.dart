import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/request_state.dart';
import '../../../admin/data/models/category_data.dart';

part 'category_state.freezed.dart';

@immutable
@freezed
sealed class CategoryState with _$CategoryState {
  const factory CategoryState({
    @Default([]) List<CategoryData> categories,
    @Default(RequestState.initial) RequestState getCategoriesStatus,
    String? errorMessage,

    CategoryData? selectedCategory,
  }) = _CategoryState;
}
