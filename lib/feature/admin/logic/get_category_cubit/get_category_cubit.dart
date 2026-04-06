import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/models/category_data.dart';
import '../../data/repos/category_repo.dart';

part 'get_category_state.dart';
part 'get_category_cubit.freezed.dart';

class GetCategoryCubit extends Cubit<GetCategoryState> {
  final CategoryRepo _categoryRepo;

  GetCategoryCubit(this._categoryRepo)
      : super(const GetCategoryState.initial());

  Future<void> getCategory(String id) async {
    if (isClosed) return;

    emit(const GetCategoryState.loading());

    final result = await _categoryRepo.getCategory(id);

    if (isClosed) return;

    result.when(
      success: (response) {
        if (!isClosed) {
          emit(GetCategoryState.success(response.data));
        }
      },
      failure: (error) {
        if (!isClosed) {
          emit(
            GetCategoryState.error(
              error.apiErrorModel.message ?? "Failed to load category",
            ),
          );
        }
      },
    );
  }

  void resetState() {
    if (!isClosed) emit(const GetCategoryState.initial());
  }
}
