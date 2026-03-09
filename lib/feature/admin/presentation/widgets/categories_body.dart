import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import 'card_options_sheet.dart';
import 'card_widget.dart';
import 'admin_appbar.dart';

  class Category {
      final String name;
      final String icon;

      Category({required this.name, required this.icon});
    }

class CategoriesBody extends StatelessWidget {
  const CategoriesBody({super.key});

  @override
  Widget build(BuildContext context) {
  

    final List<Category> categories = [
      Category(name: 'Smart TV', icon: AppIcons.tvNews),
      Category(name: 'Fridge', icon: AppIcons.fridge),
    ];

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
                  Column(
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
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}