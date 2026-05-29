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
import '../../data/models/badge_data.dart';
import '../../logic/get_badge_cubit/get_badge_cubit.dart';
import '../../logic/update_badge_cubit/update_badge_cubit.dart';

class EditBadgesBody extends StatefulWidget {
  final String badgeId;
  final BadgeData badge;

  const EditBadgesBody({super.key, required this.badgeId, required this.badge});

  @override
  State<EditBadgesBody> createState() => _EditBadgesBodyState();
}

class _EditBadgesBodyState extends State<EditBadgesBody> {
  late final TextEditingController badgeNameController;
  late final TextEditingController badgeDescriptionController;

  PlatformFile? selectedIcon;

  final filePicker = FilePickerService();

  @override
  void initState() {
    super.initState();

    badgeNameController = TextEditingController(text: widget.badge.name);

    badgeDescriptionController = TextEditingController(text: widget.badge.description);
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

  void _handleUpdate() {
    if (badgeNameController.text.trim().isEmpty) {
      CustomSnackBar.showError(context, 'Please enter badge name');
      return;
    }

    if (badgeDescriptionController.text.trim().isEmpty) {
      CustomSnackBar.showError(context, 'Please enter badge description');
      return;
    }

    context.read<UpdateBadgeCubit>().updateBadge(
      id: widget.badgeId,
      name: badgeNameController.text.trim(),
      description: badgeDescriptionController.text.trim(),
      imagePath: selectedIcon?.path,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: BlocListener<UpdateBadgeCubit, UpdateBadgeState>(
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
            child: _buildContent(context),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final isLoading = context.select<UpdateBadgeCubit, bool>(
      (cubit) => cubit.state.maybeWhen(loading: () => true, orElse: () => false),
    );

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 10.h),
        child: Column(
          children: [
            const CustomAppBar(label: 'Edit Badge'),

            SizedBox(height: 24.h),

            /// Badge Name
            AppTextField(controller: badgeNameController, label: 'Badge Name', hint: 'Enter badge name'),

            SizedBox(height: 16.h),

            /// Badge Description
            AppTextField(
              controller: badgeDescriptionController,
              label: 'Badge Description',
              hint: 'Enter badge description',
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
                      border: Border.all(color: AppColors.primaryColor.withOpacity(0.3), width: 2),
                    ),
                    child: Column(
                      children: [
                        if (selectedIcon != null)
                          SvgPicture.file(File(selectedIcon!.path!), width: 64.w, height: 64.h)
                        else if (widget.badge.badgeIcon.isNotEmpty)
                          SvgPicture.network(
                            widget.badge.badgeIcon,
                            width: 64.w,
                            height: 64.h,
                            placeholderBuilder: (_) =>
                                SizedBox(width: 64.w, height: 64.h, child: const CircularProgressIndicator()),
                            errorBuilder: (_, _, _) {
                              return Container(
                                width: 64.w,
                                height: 64.h,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Center(
                                  child: Icon(Icons.image_not_supported, size: 40.sp, color: AppColors.primaryColor),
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
                              child: Icon(Icons.add_photo_alternate, size: 40.sp, color: AppColors.primaryColor),
                            ),
                          ),

                        SizedBox(height: 8.h),

                        Text(
                          selectedIcon != null ? 'New Icon Selected' : 'Tap to change icon',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryTextColor,
                          ),
                        ),

                        SizedBox(height: 4.h),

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
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIcon = null;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                        child: const Icon(Icons.close, size: 18, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 32.h),

            /// Update Button
            CustomButton(
              isLoading: isLoading,
              onPressed: isLoading ? null : _handleUpdate,
              child: Text('Update', style: Theme.of(context).textTheme.labelMedium),
            ),

            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
