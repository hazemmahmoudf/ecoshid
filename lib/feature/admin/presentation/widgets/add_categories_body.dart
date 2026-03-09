// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/feature/admin/logic/add_category_cubit.dart/add_category_cubit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../../../core/widgets/file_picker_service.dart';

class AddCategoriesBody extends StatefulWidget {
  const AddCategoriesBody({super.key});

  @override
  State<AddCategoriesBody> createState() => _AddCategoriesBodyState();
}

class _AddCategoriesBodyState extends State<AddCategoriesBody> {
  final TextEditingController categoryController = TextEditingController();

  PlatformFile? selectedIcon;
  final filePicker = FilePickerService();

  void _pickIcon() async {
    final icon = await filePicker.pickSvg();

    if (icon != null) {
      setState(() {
        selectedIcon = icon;
      });
    }
  }

  void _handleSubmit(BuildContext context) {
    final categoryName = categoryController.text;

    if (categoryName.isEmpty) {
      CustomSnackbar.showError(context, 'Please add category name');
      return;
    }

    if (selectedIcon == null) {
      CustomSnackbar.showError(context, 'Please upload a category icon');
      return;
    }

    context.read<AddCategoryCubit>().addCategory(
      name: categoryName,
      iconPath: selectedIcon!.path!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 60.h),
              child: BlocConsumer<AddCategoryCubit, AddCategoryState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (response) {
                      CustomSnackbar.showSuccess(context, response.message);
                      categoryController.clear();
                      setState(() {
                        selectedIcon = null;
                      });
                      context.pop();
                    },
                    error: (message) {
                      CustomSnackbar.showError(context, message);
                    },
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  final isLoading = state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  );

                  return Column(
                    children: [
                      const CustomAppBar(label: 'Add Categories'),
                      SizedBox(height: 24.h),

                      // Text Field
                      AppTextField(
                        controller: categoryController,
                        label: 'Category Name',
                        hint: 'Enter category name',
                      ),
                      SizedBox(height: 16.h),

                      // Icon Upload Section
                      Stack(
                        children: [
                          GestureDetector(
                            onTap: _pickIcon,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 32.h),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.kColor,
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(
                                  color: AppColors.primaryColor.withOpacity(
                                    0.3,
                                  ),
                                  width: 2,
                                ),
                              ),
                              child: Column(
                                children: [
                                  selectedIcon != null
                                      ? SvgPicture.file(
                                          File(selectedIcon!.path!),
                                          width: 64.w,
                                          height: 64.h,
                                        )
                                      : Icon(
                                          Icons.add_photo_alternate,
                                          size: 64.sp,
                                          color: AppColors.background2Color,
                                        ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    selectedIcon != null
                                        ? 'Icon Selected'
                                        : 'Upload Category Icon',
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryTextColor,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    'Tap to select SVG icon',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (selectedIcon != null)
                            Positioned(
                              top: 10,
                              right: 10,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedIcon = null;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 32.h),

                      // Submit Button
                      CustomButton(
                        isLoading: isLoading,
                        onPressed: isLoading
                            ? null
                            : () {
                                _handleSubmit(context);
                              },
                        child: Text(
                          'Submit',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
