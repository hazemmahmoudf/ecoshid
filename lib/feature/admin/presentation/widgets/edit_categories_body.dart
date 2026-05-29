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
import '../../data/models/category_data.dart';
import '../../logic/update_category_cubit/update_category_cubit.dart';

class EditCategoriesBody extends StatefulWidget {
  final String categoryId;
  final CategoryData category;

  const EditCategoriesBody({super.key, required this.categoryId, required this.category});

  @override
  State<EditCategoriesBody> createState() => _EditCategoriesBodyState();
}

class _EditCategoriesBodyState extends State<EditCategoriesBody> {
  late final TextEditingController categoryController;
  PlatformFile? selectedIcon;
  final filePicker = FilePickerService();

  @override
  void initState() {
    super.initState();
    categoryController = TextEditingController(text: widget.category.name);
  }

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

  void _handleUpdate(String categoryId) {
    if (categoryController.text.trim().isEmpty) {
      CustomSnackBar.showError(context, 'Please enter category name');
      return;
    }

    context.read<UpdateCategoryCubit>().updateCategory(
      id: categoryId,
      name: categoryController.text.trim(),
      iconPath: selectedIcon?.path,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(child: SafeArea(child: _buildContent(context, widget.category))),
    );
  }

  Widget _buildContent(BuildContext context, CategoryData category) {
    final isLoading = context.select<UpdateCategoryCubit, bool>(
      (cubit) => cubit.state.maybeWhen(loading: () => true, orElse: () => false),
    );

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 10.h),
        child: Column(
          children: [
            const CustomAppBar(label: 'Edit Category'),
            SizedBox(height: 24.h),

            /// Category Name
            AppTextField(controller: categoryController, label: 'Category Name', hint: 'Enter category name'),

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
                      border: Border.all(color: AppColors.primaryColor.withOpacity(0.3), width: 2),
                    ),
                    child: Column(
                      children: [
                        if (selectedIcon != null)
                          SvgPicture.file(File(selectedIcon!.path!), width: 64.w, height: 64.h)
                        else if (category.categoryIcon.isNotEmpty)
                          SvgPicture.network(
                            category.categoryIcon,
                            width: 64.w,
                            height: 64.h,
                            placeholderBuilder: (_) => const CircularProgressIndicator(),
                            errorBuilder: (_, _, _) => Icon(Icons.image_not_supported, size: 40.sp),
                          )
                        else
                          Icon(Icons.image, size: 40.sp, color: AppColors.primaryColor),

                        SizedBox(height: 8.h),
                        Text(
                          selectedIcon != null ? 'New Icon Selected' : 'Tap to change icon',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryTextColor,
                          ),
                        ),
                        Text(
                          'SVG icons only',
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
                if (selectedIcon != null)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: IconButton(
                      onPressed: () => setState(() => selectedIcon = null),
                      icon: const CircleAvatar(
                        backgroundColor: Colors.red,
                        radius: 12,
                        child: Icon(Icons.close, size: 16, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 40.h),

            /// Update Button
            CustomButton(
              onPressed: isLoading ? null : () => _handleUpdate(widget.categoryId),
              isLoading: isLoading,
              child: Text('Update Category', style: Theme.of(context).textTheme.labelLarge),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
