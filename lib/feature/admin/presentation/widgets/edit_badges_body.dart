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
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/file_picker_service.dart';
import '../../logic/get_badge_cubit/get_badge_cubit.dart';
import '../../logic/update_badge_cubit/update_badge_cubit.dart';

class EditBadgesBody extends StatefulWidget {
  final String badgeId;

  const EditBadgesBody({
    super.key,
    required this.badgeId,
  });

  @override
  State<EditBadgesBody> createState() => _EditBadgesBodyState();
}

class _EditBadgesBodyState extends State<EditBadgesBody> {
  final TextEditingController badgeNameController = TextEditingController();
  final TextEditingController badgeDescriptionController =
      TextEditingController();
  PlatformFile? selectedIcon;
  final filePicker = FilePickerService();

  @override
  void initState() {
    super.initState();
    context.read<GetBadgeCubit>().getBadge(widget.badgeId);
  }

  @override
  void dispose() {
    badgeNameController.dispose();
    badgeDescriptionController.dispose();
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

  void _handleUpdate(Object badge) {
    if (badgeNameController.text.isEmpty) {

      CustomSnackBar.showError(context, 'Please enter badge name');
      return;
    }

    if (badgeDescriptionController.text.isEmpty) {
      CustomSnackBar.showError(context, 'Please enter badge description');
      return;
    }

    final String newName = badgeNameController.text;
    final String newDescription = badgeDescriptionController.text;
    final String? newIconPath = selectedIcon?.path;

    context.read<UpdateBadgeCubit>().updateBadge(
          id: widget.badgeId,
          name: newName,
          description: newDescription,
          imagePath: newIconPath,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: BlocBuilder<GetBadgeCubit, GetBadgeState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => _buildLoadingState(),
                success: (badge) {
                  if (badgeNameController.text.isEmpty && mounted) {
                    badgeNameController.text = badge.name;
                    badgeDescriptionController.text = badge.description;
                  }

                  return _buildContent(context, badge);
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
            const CustomAppBar(label: 'Edit Badge'),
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
            const CustomAppBar(label: 'Edit Badge'),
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

  Widget _buildContent(BuildContext context, dynamic badge) {
    if (badgeNameController.text.isEmpty) {
      badgeNameController.text = badge.name;
      badgeDescriptionController.text = badge.description;
    }

    final isLoading = context.select<UpdateBadgeCubit, bool>(
      (cubit) => cubit.state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      ),
    );

    return BlocListener<UpdateBadgeCubit, UpdateBadgeState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (response) {
            CustomSnackBar.showSuccess(context, response.message);
            setState(() {
              selectedIcon = null;
            });
            context.read<GetBadgeCubit>().getBadge(widget.badgeId);
            context.pop();
          },
          error: (message) {

            CustomSnackBar.showError(context, message);
          },
          orElse: () {},
        );
      },
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 25.h),
          child: Column(
            children: [
              const CustomAppBar(label: 'Edit Badge'),
              SizedBox(height: 24.h),

              /// Badge Name
              AppTextField(
                controller: badgeNameController,
                label: 'Badge Name',
                hint: 'Current: ${badge.name}',
              ),

              SizedBox(height: 16.h),

              /// Badge Description
              AppTextField(
                controller: badgeDescriptionController,
                label: 'Badge Description',
                hint: 'Current: ${badge.description}',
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
                          else if (badge.badgeIcon.isNotEmpty)
                            SvgPicture.network(
                              badge.badgeIcon,
                              width: 64.w,
                              height: 64.h,
                              placeholderBuilder: (context) => SizedBox(
                                width: 64.w,
                                height: 64.h,
                                child: const CircularProgressIndicator(),
                              ),
                              errorBuilder: (context, error, stackTrace) {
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
                            Container(
                              width: 64.w,
                              height: 64.h,
                              decoration: BoxDecoration(
                                color: AppColors.primaryColor.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.add_photo_alternate,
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

              SizedBox(height: 32.h),

              /// Update Button
              CustomButton(
                isLoading: isLoading,
                onPressed: isLoading ? null : () => _handleUpdate(badge),
                child: Text(
                  'Update',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
