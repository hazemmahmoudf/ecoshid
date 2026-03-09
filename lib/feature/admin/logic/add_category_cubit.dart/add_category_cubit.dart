import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/models/add_category_response_body.dart';
import '../../data/repos/category_repo.dart';
part 'add_category_state.dart';
part 'add_category_cubit.freezed.dart';

class AddCategoryCubit extends Cubit<AddCategoryState> {
  final CategoryRepo _categoryRepo;

  AddCategoryCubit(this._categoryRepo)
      : super(const AddCategoryState.initial());

  Future<void> addCategory({
    required String name,
    required String iconPath,
  }) async {
    if (isClosed) return;

    emit(const AddCategoryState.loading());

    final result = await _categoryRepo.addCategory(
      name: name,
      iconPath: iconPath,
    );

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(AddCategoryState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            AddCategoryState.error(
              error.apiErrorModel.message ?? "Failed to add category",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const AddCategoryState.initial());
  }
}