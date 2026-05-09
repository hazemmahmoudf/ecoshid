// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_text_field.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:ecoshid/core/widgets/error_text.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../data/repos/plan_repo.dart';
import '../../../logic/edit_plan/edit_plan_cubit.dart';
import '../../../logic/edit_plan/edit_plan_state.dart';

export '../../../logic/edit_plan/edit_plan_cubit.dart' show LimitType;

/// Bottom sheet for editing an existing plan
/// Shows only Cost and Limit fields with current values as hints
void showEditPlanBottomSheet({
  required BuildContext context,
  required String planId,
  required double currentCost,
  required double currentLimit,
  VoidCallback? onEditComplete,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.3),
    builder: (context) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: EditPlanBottomSheet(
        planId: planId,
        currentCost: currentCost,
        currentLimit: currentLimit,
        onEditComplete: onEditComplete,
      ),
    ),
  );
}

class EditPlanBottomSheet extends StatefulWidget {
  final String planId;
  final double currentCost;
  final double currentLimit;
  final VoidCallback? onEditComplete;

  const EditPlanBottomSheet({
    super.key,
    required this.planId,
    required this.currentCost,
    required this.currentLimit,
    this.onEditComplete,
  });

  @override
  State<EditPlanBottomSheet> createState() => _EditPlanBottomSheetState();
}

class _EditPlanBottomSheetState extends State<EditPlanBottomSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          EditPlanCubit(getIt<PlanRepo>(), planId: widget.planId),
      child: EditPlanBottomSheetContent(
        formKey: _formKey,
        currentCost: widget.currentCost,
        currentLimit: widget.currentLimit,
        onEditComplete: widget.onEditComplete,
      ),
    );
  }
}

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
  State<EditPlanBottomSheetContent> createState() =>
      _EditPlanBottomSheetContentState();
}

class _EditPlanBottomSheetContentState
    extends State<EditPlanBottomSheetContent> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<EditPlanCubit, EditPlanState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (plan) {
            // Show success message
            CustomSnackBar.showSuccess(context, 'Plan updated successfully!');
            // Close bottom sheet after short delay
            Future.delayed(const Duration(seconds: 1), () {
              if (mounted && Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
                // Call callback to refresh parent data
                widget.onEditComplete?.call();
              }
            });
          },
          error: (message) {
            // Error will be displayed via ErrorText widget in the form
            CustomSnackBar.showError(context, message);
          },
        );
      },
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 7, 48, 25),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
            child: SingleChildScrollView(
              child: Form(
                key: widget.formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Center(
                      child: Text(
                        'Edit Plan',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    Gap(24.h),

                    // ===== PLAN TYPE SELECTION =====
                    Text(
                      'Choose what to update',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    Gap(12.h),

                    BlocBuilder<EditPlanCubit, EditPlanState>(
                      builder: (context, state) {
                        final cubit = context.read<EditPlanCubit>();

                        return Column(
                          children: [
                            // Cost Option (Default)
                            RadioListTile<LimitType>(
                              title: const Text("Update monthly cost (EGP)"),
                              activeColor: AppColors.primaryColor,
                              value: LimitType.cost,
                              groupValue: cubit.selectedType,
                              onChanged: (value) {
                                setState(() {
                                  cubit.changePlanType(LimitType.cost);
                                  widget.formKey.currentState?.reset();
                                });
                              },
                            ),

                            // Limit Option
                            RadioListTile<LimitType>(
                              title: const Text("Update monthly limit (KWh)"),
                              activeColor: AppColors.primaryColor,
                              value: LimitType.kwh,
                              groupValue: cubit.selectedType,
                              onChanged: (value) {
                                setState(() {
                                  cubit.changePlanType(LimitType.kwh);
                                  widget.formKey.currentState?.reset();
                                });
                              },
                            ),
                          ],
                        );
                      },
                    ),

                    Gap(20.h),

                    // ===== INPUT FIELD (Dynamic based on selection) =====
                    BlocBuilder<EditPlanCubit, EditPlanState>(
                      builder: (context, state) {
                        final cubit = context.read<EditPlanCubit>();

                        if (cubit.selectedType == LimitType.cost) {
                          return AppTextField(
                            label: 'New Monthly Cost (EGP)',
                            hint:
                                'Current: ${widget.currentCost.toStringAsFixed(2)}',
                            controller: cubit.costController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: (value) => Validators.positiveNumber(
                              value,
                              fieldName: 'Cost',
                            ),
                          );
                        } else {
                          return AppTextField(
                            label: 'New Monthly Limit (KWh)',
                            hint:
                                'Current: ${widget.currentLimit.toStringAsFixed(2)}',
                            controller: cubit.limitController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: (value) => Validators.positiveNumber(
                              value,
                              fieldName: 'Limit',
                            ),
                          );
                        }
                      },
                    ),

                    Gap(24.h),

                    // ===== SUBMIT BUTTON =====
                    BlocBuilder<EditPlanCubit, EditPlanState>(
                      builder: (context, state) {
                        final isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );

                        final errorMessage = state.maybeWhen(
                          error: (message) => message,
                          orElse: () => null,
                        );

                        return Column(
                          children: [
                            CustomButton(
                              isLoading: isLoading,
                              expand: true,
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      // Clear any previous error when attempting new submission
                                      context
                                          .read<EditPlanCubit>()
                                          .clearError();

                                      if (!widget.formKey.currentState!
                                          .validate()) {
                                        return;
                                      }
                                      context
                                          .read<EditPlanCubit>()
                                          .submitEditPlan();
                                    },
                              child: Text(
                                'Update Plan',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                            ),
                            // Display error message if present
                            if (errorMessage != null)
                              Column(
                                children: [
                                  Gap(12.h),
                                  ErrorText(message: errorMessage),
                                ],
                              ),
                          ],
                        );
                      },
                    ),

                    Gap(12.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
