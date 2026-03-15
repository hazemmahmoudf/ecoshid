import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/di/dependency_injection.dart';
import '../../../core/widgets/custom_snackbar.dart';
import '../logic/get_category_cubit/get_category_cubit.dart';
import '../logic/update_category_cubit/update_category_cubit.dart';
import 'widgets/edit_categories_body.dart';

class EditCategoriesScreen extends StatelessWidget {
  final String categoryId;

  const EditCategoriesScreen({
    super.key,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<GetCategoryCubit>()..getCategory(categoryId),
        ),
        BlocProvider(
          create: (_) => getIt<UpdateCategoryCubit>(),
        ),
      ],
      child: BlocListener<UpdateCategoryCubit, UpdateCategoryState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (response) {
              CustomSnackbar.showSuccess(context, response.message); 
              context.pop();
            },
            error: (message) {
              CustomSnackbar.showError(context, message);
            },
            orElse: () {},
          );
        },
        child: EditCategoriesBody(categoryId: categoryId),
      ),
    );
  }
}
