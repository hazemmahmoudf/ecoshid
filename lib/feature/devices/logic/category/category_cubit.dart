import 'package:ecoshid/feature/devices/data/models/category_model.dart';
import 'package:ecoshid/feature/devices/data/repos/devices_repo.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import 'category_state.dart';

class CategoryCubit extends HydratedCubit<CategoryState> {
  final DevicesRepo _devicesRepo;
  CategoryCubit({required DevicesRepo devicesRepo})
      : _devicesRepo = devicesRepo,
        super(const CategoryState());

  Future<void> getCategories() async {
    emit(state.copyWith(getCategoriesStatus: RequestState.loading));
    final result = await _devicesRepo.getAllCategories();
    result.when(
      success: (categories) {
        emit(
          state.copyWith(
            getCategoriesStatus: RequestState.success,
            categories: categories,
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

  void selectCategory(CategoryModel? category) {
    emit(state.copyWith(selectedCategory: category));
  }

  void clearSelection() {
    emit(state.copyWith(selectedCategory: null));
  }

  @override
  CategoryState? fromJson(Map<String, dynamic> json) {
    try {
      return CategoryState(
        categories: (json['categories'] as List)
            .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(CategoryState state) {
    return {
      'categories': state.categories.map((e) => e.toJson()).toList(),
    };
  }
}
