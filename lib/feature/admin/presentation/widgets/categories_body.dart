import 'package:ecoshid/feature/admin/presentation/widgets/no_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../../../core/widgets/error_text.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../logic/categories_cubit/categories_cubit.dart';
import '../../logic/delete_category_cubit/delete_category_cubit.dart';
import 'card_options_sheet.dart';
import 'card_widget.dart';
import 'admin_appbar.dart';

class CategoriesBody extends StatefulWidget {
  const CategoriesBody({super.key});

  @override
  State<CategoriesBody> createState() => _CategoriesBodyState();
}

class _CategoriesBodyState extends State<CategoriesBody> {
  bool _wasRouteCurrent = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    final isRouteCurrent = route != null && route.isCurrent;

    // Fetch when route transitions from not-current to current
    // Only fetch if the cubit is not already loading
    if (isRouteCurrent && !_wasRouteCurrent) {
      final cubit = context.read<CategoriesCubit>();
      // Check if not already loading to avoid duplicate API calls
      final isLoading = cubit.state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      );
      if (!isLoading) {
        cubit.fetchCategories();
      }
    }
    _wasRouteCurrent = isRouteCurrent;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: BlocListener<DeleteCategoryCubit, DeleteCategoryState>(
            listener: (context, state) {
              state.maybeWhen(
                success: (response) {
                  CustomSnackbar.showSuccess(context, response.message ?? 'Category deleted successfully');
                  // Refresh categories list after successful deletion
                  context.read<CategoriesCubit>().fetchCategories();
                },
                error: (message) {
                  CustomSnackbar.showError(context, message);
                },
                orElse: () {},
              );
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(top: 40.h, left: 16.w, right: 16.w),
                child: Column(
                  children: [
                    AdminAppbar(
                      text: 'Categories',
                      onTap: () {
                        context.push(AppRouter.kAddCategories);
                      },
                    ),
                    SizedBox(height: 40.h),
                    BlocBuilder<CategoriesCubit, CategoriesState>(
                      builder: (context, state) {
                        return state.maybeWhen(
                          loading: () => _buildLoadingIndicator(),
                          success: (categories) => _buildCategoriesList(
                            context,
                            categories,
                          ),
                          error: (message) => _buildErrorWidget(message),
                          orElse: () => const SizedBox.shrink(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: const CircularProgressIndicator(
        color: AppColors.primaryColor,
      ),
    );
  }

  Widget _buildErrorWidget(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: ErrorText(message: message),
    );
  }

  Widget _buildCategoriesList(BuildContext context, List categories) {
    if (categories.isEmpty) {
      return const NoWidget(text: 'No categories available yet', secondryText: 'categories');
    }

    return Column(
      children: List.generate(
        categories.length,
        (index) {
          final category = categories[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 20.h),
            child: CardWidget(
              title: category.name,
              icon: category.categoryIcon,
              onTap: () {
                CardOptionsSheet.show(
                  context,
                  title: category.name,
                  iconPath: category.categoryIcon,
                  onEdit: () {
                    context.pop();
                    context.push('${AppRouter.kEditCategories}/${category.id}');
                  },
                  onDelete: () {
                    showConfirmDialog(
                      context: context,
                      title:
                          'Are you sure you want to delete this category ?',
                      cancelText: 'Cancel',
                      confirmText: 'Confirm',
                      confirmButtonColor: AppColors.errorColor,
                      titleAlign: TextAlign.center,
                      onCancel: () => context.pop(),
                      onConfirm: () {
                      context.read<DeleteCategoryCubit>().deleteCategory(category.id);
                        context.pop(); // close dialog
                        context.pop(); // close sheet
                      },
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}