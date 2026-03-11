import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/models/update_category_response_body.dart';
import '../../data/repos/category_repo.dart';

part 'update_category_state.dart';
part 'update_category_cubit.freezed.dart';

class UpdateCategoryCubit extends Cubit<UpdateCategoryState> {
  final CategoryRepo _categoryRepo;

  UpdateCategoryCubit(this._categoryRepo)
      : super(const UpdateCategoryState.initial());

  Future<void> updateCategory({
    required String id,
    required String name,
    String? iconPath,
  }) async {
    if (isClosed) return;

    emit(const UpdateCategoryState.loading());

    final result = await _categoryRepo.updateCategory(
      id: id,
      name: name,
      iconPath: iconPath,
    );

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(UpdateCategoryState.success(response));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            UpdateCategoryState.error(
              error.apiErrorModel.message ?? "Failed to update category",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const UpdateCategoryState.initial());
  }
}
