import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/request_state.dart';
import '../../data/models/category_model.dart';

part 'category_state.freezed.dart';
@immutable
@freezed
sealed class CategoryState with _$CategoryState {
  const factory CategoryState(
  {
    @Default([]) List<CategoryModel> categories,
    @Default(RequestState.initial) RequestState getCategoriesStatus,
    String? errorMessage,

    CategoryModel? selectedCategory,


  }
      )=_CategoryState;
}

