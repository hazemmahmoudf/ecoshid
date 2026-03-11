import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../feature/auth/data/model/default_response.dart';
import '../../data/repos/category_repo.dart';

part 'delete_category_state.dart';
part 'delete_category_cubit.freezed.dart';

class DeleteCategoryCubit extends Cubit<DeleteCategoryState> {
  final CategoryRepo _categoryRepo;

  DeleteCategoryCubit(this._categoryRepo)
      : super(const DeleteCategoryState.initial());

  Future<void> deleteCategory(String id) async {
    if (isClosed) return;

    emit(const DeleteCategoryState.loading());

    final result = await _categoryRepo.deleteCategory(id);

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(DeleteCategoryState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            DeleteCategoryState.error(
              error.apiErrorModel.message ?? "Failed to delete category",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const DeleteCategoryState.initial());
  }
}
