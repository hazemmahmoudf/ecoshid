// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_text_field.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../logic/edit_plan/edit_plan_cubit.dart';
import '../../logic/edit_plan/edit_plan_state.dart';

class EditPlanBottomSheetContent extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final double currentCost;
  final double currentLimit;
  final VoidCallback? onEditComplete;

  const EditPlanBottomSheetContent({
    super.key,
    required this.formKey,
    required this.currentCost,
    required this.currentLimit,
    this.onEditComplete,
  });

  @override
  State<EditPlanBottomSheetContent> createState() => _EditPlanBottomSheetContentState();
}

class _EditPlanBottomSheetContentState extends State<EditPlanBottomSheetContent> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: BlocListener<EditPlanCubit, EditPlanState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (_) {
              CustomSnackBar.showSuccess(context, 'Plan updated successfully!');
              Future.delayed(const Duration(seconds: 1), () {
                if (mounted && Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                  widget.onEditComplete?.call();
                }
              });
            },
            error: (message) => CustomSnackBar.showError(context, message),
          );
        },
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.bgCardColor.withOpacity(0.95),
                border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
              ),
              padding: EdgeInsets.fromLTRB(16.w,12.h, 16.w, 24.h),
              child: SingleChildScrollView(
                child: Form(
                  key: widget.formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 35.w,
                        height:4.h,
                        margin: EdgeInsets.only(bottom: 16.h),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                      ),

                      Text('Edit Plan', style: TextStyle(color: AppColors.background2Color, fontSize:18.sp, fontWeight: FontWeight.bold)),
                      Gap(16.h),

                      BlocBuilder<EditPlanCubit, EditPlanState>(
                        builder: (context, state) {
                          final cubit = context.read<EditPlanCubit>();
                          return Column(
                            children: [
                              _buildStyledOption(cubit, LimitType.kwh, "Energy (Kwh)"),
                              Gap(8.h),
                              _buildStyledOption(cubit, LimitType.cost, "Cost (EGP)"),
                            ],
                          );
                        },
                      ),

                      Gap(16.h),

                      BlocBuilder<EditPlanCubit, EditPlanState>(
                        builder: (context, state) {
                          final cubit = context.read<EditPlanCubit>();
                          return Theme(
                            data: Theme.of(context).copyWith(
                              textTheme: Theme.of(context).textTheme.copyWith(
                                titleMedium: TextStyle(color: AppColors.background2Color, fontSize: 14.sp),
                              ),
                            ),
                            child: AppTextField(
                              label: cubit.selectedType == LimitType.cost ? 'New Monthly Cost (EGP)' : 'New Monthly Limit (KWh)',
                              hint: cubit.selectedType == LimitType.cost ? 'Current: ${widget.currentCost.toStringAsFixed(2)}' : 'Current: ${widget.currentLimit.toStringAsFixed(2)}',
                              controller: cubit.selectedType == LimitType.cost ? cubit.costController : cubit.limitController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              validator: (value) => Validators.positiveNumber(value, fieldName: 'Value'),
                            ),
                          );
                        },
                      ),

                      Gap(24.h),

                      BlocBuilder<EditPlanCubit, EditPlanState>(
                        builder: (context, state) {
                          final isLoading = state.maybeWhen(loading: () => true, orElse: () => false);
                          return CustomButton(
                            isLoading: isLoading,
                            height: 45.h,
                            expand: true,
                            onPressed: isLoading ? null : () {
                              if (!widget.formKey.currentState!.validate()) return;
                              context.read<EditPlanCubit>().submitEditPlan();
                            },
                            child: Text('Update Plan', style: TextStyle(fontSize: 14.sp,color: AppColors.background2Color, fontWeight: FontWeight.bold)),
                          );
                        },
                      ),
                      Gap(16.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStyledOption(EditPlanCubit cubit, LimitType type, String title) {
    final isSelected = cubit.selectedType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          cubit.changePlanType(type);
          widget.formKey.currentState?.reset();
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical:12.h, horizontal:16.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: isSelected ? AppColors.primaryColor : Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, size:20.sp, color: isSelected ? AppColors.primaryColor : Colors.white),
            Gap(12.w),
            Text(title, style: TextStyle(color: Colors.white, fontSize:14.sp, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}