import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/di/dependency_injection.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../data/models/category_data.dart';
import '../logic/get_category_cubit/get_category_cubit.dart';
import '../logic/update_category_cubit/update_category_cubit.dart';
import 'widgets/edit_categories_body.dart';

class EditCategoriesScreen extends StatelessWidget {
  final String categoryId;
  final CategoryData category;

  const EditCategoriesScreen({super.key, required this.categoryId, required this.category});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<GetCategoryCubit>(),
        ),
        BlocProvider(create: (_) => getIt<UpdateCategoryCubit>()),
      ],
      child: BlocListener<UpdateCategoryCubit, UpdateCategoryState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (response) {
              CustomSnackBar.showSuccess(context, response.message);
              context.pop();
            },
            error: (message) {
              CustomSnackBar.showError(context, message);
            },
            orElse: () {},
          );
        },
        child: EditCategoriesBody(categoryId: categoryId, category: category),
      ),
    );
  }
}
