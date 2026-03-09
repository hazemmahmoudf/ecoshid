import 'package:ecoshid/feature/admin/presentation/widgets/no_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/error_text.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../logic/categories_cubit.dart';
import 'card_options_sheet.dart';
import 'card_widget.dart';
import 'admin_appbar.dart';

class CategoriesBody extends StatefulWidget {
  const CategoriesBody({super.key});

  @override
  State<CategoriesBody> createState() => _CategoriesBodyState();
}

class _CategoriesBodyState extends State<CategoriesBody> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Refresh categories when returning to this screen from another route
    final route = ModalRoute.of(context);
    if (route != null && route.isCurrent) {
      context.read<CategoriesCubit>().fetchCategories();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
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
              icon: category.icon,
              onTap: () {
                CardOptionsSheet.show(
                  context,
                  title: category.name,
                  iconPath: category.icon,
                  onEdit: () {
                    context.pop();
                    context.push(AppRouter.kEditCategories);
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