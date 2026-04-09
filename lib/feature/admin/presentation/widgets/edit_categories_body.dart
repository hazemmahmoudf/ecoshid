// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/widgets/file_picker_service.dart';
import '../../logic/get_category_cubit/get_category_cubit.dart';
import '../../logic/update_category_cubit/update_category_cubit.dart';

class EditCategoriesBody extends StatefulWidget {
  final String categoryId;

  const EditCategoriesBody({
    super.key,
    required this.categoryId,
  });

  @override
  State<EditCategoriesBody> createState() => _EditCategoriesBodyState();
}

class _EditCategoriesBodyState extends State<EditCategoriesBody> {
  final TextEditingController categoryController = TextEditingController();
  PlatformFile? selectedIcon;
  final filePicker = FilePickerService();

  @override
  void dispose() {
    categoryController.dispose();
    super.dispose();
  }

  void _pickIcon() async {
    final icon = await filePicker.pickSvg();
    if (icon != null) {
      setState(() {
        selectedIcon = icon;
      });
    }
  }

  void _handleUpdate(String currentName, String categoryId) {
    if (categoryController.text.isEmpty) {

      CustomSnackBar.showError(context, 'Please enter category name');
      return;
    }

    // Prepare update data - only send what changed
    final String newName = categoryController.text;
    final String? newIconPath = selectedIcon?.path;

    // Call update API
    context.read<UpdateCategoryCubit>().updateCategory(
          id: categoryId,
          name: newName,
          iconPath: newIconPath,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: BlocBuilder<GetCategoryCubit, GetCategoryState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => _buildLoadingState(),
                success: (category) {
                  // Pre-fill the name field if empty
                  if (categoryController.text.isEmpty && mounted) {
                    categoryController.text = category.name;
                  }

                  return _buildContent(context, category);
                },
                error: (message) => _buildErrorState(message),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 25.h),
        child: Column(
          children: [
            const CustomAppBar(label: 'Edit Category'),
            SizedBox(height: 60.h),
            const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 25.h),
        child: Column(
          children: [
            const CustomAppBar(label: 'Edit Category'),
            SizedBox(height: 60.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, dynamic category) {
    // Set the name once when the category is loaded
    if (categoryController.text.isEmpty) {
      categoryController.text = category.name;
    }

    final isLoading = context.select<UpdateCategoryCubit, bool>(
      (cubit) => cubit.state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      ),
    );

    return BlocListener<UpdateCategoryCubit, UpdateCategoryState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (response) {
            // Reset the selected icon
            setState(() {
              selectedIcon = null;
            });
            // Refresh the category data to display the new icon
            context.read<GetCategoryCubit>().getCategory(widget.categoryId);
          },
          orElse: () {},
        );
      },
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 25.h),
          child: Column(
            children: [
              const CustomAppBar(label: 'Edit Category'),
              SizedBox(height: 24.h),

              /// Category Name
              AppTextField(
                controller: categoryController,
                label: 'Category Name',
                hint: 'Current: ${category.name}',
              ),

              SizedBox(height: 16.h),

              /// Icon Section
              Stack(
                children: [
                  GestureDetector(
                    onTap: isLoading ? null : _pickIcon,
                    child: Container(
                    padding: EdgeInsets.symmetric(vertical: 32.h),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.kColor,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: AppColors.primaryColor.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: Column(
                      children: [
                        if (selectedIcon != null)
                          SvgPicture.file(
                            File(selectedIcon!.path!),
                            width: 64.w,
                            height: 64.h,
                            placeholderBuilder: (context) => SizedBox(
                              width: 64.w,
                              height: 64.h,
                              child: const CircularProgressIndicator(),
                            ),
                          )
                        else if (category.categoryIcon.isNotEmpty)
                          SvgPicture.network(
                            category.categoryIcon,
                            width: 64.w,
                            height: 64.h,
                            placeholderBuilder: (context) => SizedBox(
                              width: 64.w,
                              height: 64.h,
                              child: const CircularProgressIndicator(),
                            ),
                            errorBuilder: (context, error, stackTrace) {
                              // Fallback when SVG fails to load
                              return Container(
                                width: 64.w,
                                height: 64.h,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 40.sp,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              );
                            },
                          )
                        else
                          // Show placeholder when icon URL is empty
                          Container(
                            width: 64.w,
                            height: 64.h,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.image,
                                size: 40.sp,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        SizedBox(height: 8.h),
                        Text(
                          selectedIcon != null
                              ? 'New Icon Selected'
                              : 'Tap to change icon',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryTextColor,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'SVG icons only',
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

              SizedBox(height: 40.h),

              /// Update Button
              BlocBuilder<UpdateCategoryCubit, UpdateCategoryState>(
                builder: (context, state) {
                  return CustomButton(
                    onPressed: isLoading
                        ? null
                        : () => _handleUpdate(category.name, widget.categoryId),
                    isLoading: isLoading,
                    child: Text(
                      'Update Category',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  );
                },
              ),

              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
