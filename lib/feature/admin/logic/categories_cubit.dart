import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/networking/api_result.dart';
import '../data/models/categories_response_body.dart';
import '../data/repos/category_repo.dart';


part 'categories_state.dart';
part 'categories_cubit.freezed.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final CategoryRepo _categoryRepo;

  CategoriesCubit(this._categoryRepo)
      : super(const CategoriesState.initial());

  Future<void> fetchCategories() async {
    emit(const CategoriesState.loading());

    final result = await _categoryRepo.getCategories();

    result.when(
      success: (response) {
        emit(CategoriesState.success(response.data));
      },
      failure: (error) {
        emit(
          CategoriesState.error(
            error.apiErrorModel.message ?? 'Failed to load categories',
          ),
        );
      },
    );
  }

  void reset() => emit(const CategoriesState.initial());
}
