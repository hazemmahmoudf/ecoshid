import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import '../../../admin/data/models/category_data.dart';
import '../../../admin/data/repos/category_repo.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepo _categoryRepo;
  CategoryCubit({ required CategoryRepo categoryRepo})
    : _categoryRepo = categoryRepo,
      super(const CategoryState());

  Future<void> getCategories() async {
    emit(state.copyWith(getCategoriesStatus: RequestState.loading));
    final result = await _categoryRepo.getCategories();
    result.when(
      success: (categories) {
        emit(
          state.copyWith(
            getCategoriesStatus: RequestState.success,
            categories: categories.data,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(
            getCategoriesStatus: RequestState.failure,
            errorMessage: error.toString(),
          ),
        );
      },
    );
  }

  void selectCategory(CategoryData? category) {
    emit(state.copyWith(selectedCategory: category));
  }

  void clearSelection() {
    emit(state.copyWith(selectedCategory: null));
  }
}
