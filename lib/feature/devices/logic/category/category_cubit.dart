import 'package:ecoshid/feature/devices/data/models/category_model.dart';
import 'package:ecoshid/feature/devices/data/repos/devices_repo.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/utils/request_state.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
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
}
