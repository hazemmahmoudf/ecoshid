// ignore_for_file: deprecated_member_use, avoid_print, use_build_context_synchronously

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:ecoshid/core/widgets/error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:gap/gap.dart';
import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/helper/functions/show_cupertino_date_picker.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../home/logic/home/home_cubit.dart';
import 'this_month_usage.dart';
import '../../../logic/plan/plan_cubit.dart';
import '../../../logic/plan/plan_state.dart';
import '../../../logic/add_plan/add_plan_cubit.dart';
import '../../../logic/add_plan/add_plan_state.dart';
export '../../../logic/add_plan/add_plan_cubit.dart';

class AddPlanBody extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  const AddPlanBody({
    super.key,
    required this.formKey,
  });

  @override
  State<AddPlanBody> createState() => _AddPlanBodyState();
}

class _AddPlanBodyState extends State<AddPlanBody> {
  @override
  void initState() {
    super.initState();
    // Fetch current plan data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlanCubit>().getCurrentPlan();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlanCubit, PlanState>(
      builder: (context, planState) {
        return planState.when(
          initial: () {
            return _buildUI(context, null, isLoading: true);
          },
          loading: () {
            return _buildUI(context, null, isLoading: true);
          },
          success: (planResponse) {
            return _buildUI(context, planResponse, isLoading: false);
          },
          error: (message) {
            return _buildUI(context, null, isLoading: false);
          },
        );
      },
    );
  }

  Widget _buildUI(BuildContext context, dynamic planResponse,
      {bool isLoading = false}) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
              child: isLoading
                  ? Skeletonizer(
                      enabled: true,
                      child: _buildFormContent(context, planResponse),
                    )
                  : _buildFormContent(context, planResponse),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormContent(BuildContext context, dynamic planResponse) {
    final addPlanCubit = context.read<AddPlanCubit>();

    return BlocListener<AddPlanCubit, AddPlanState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (plan) {
            // Show success message
            CustomSnackBar.showSuccess(
              context,
              'Plan added successfully!',
            );
            getIt<HomeCubit>().getDashboard();
            // Refresh plan data when added
            context.read<PlanCubit>().getCurrentPlan();
            // Navigate back after short delay
            Future.delayed(const Duration(seconds: 1), () {
              if (mounted) {
                if (GoRouter.of(context).canPop()) {
                  GoRouter.of(context).pop();
                }
              }
            });
          },
          error: (message) {
            // Error will be displayed via ErrorText widget in the form
            // No snackbar needed
          },
        );
      },
      child: Form(
        key: widget.formKey,
        child: Column(
          children: [
            // App Bar
            CustomAppBar(
              label: 'Add Plan',
              showBackIcon: true,
              isPlanScreen: false,
            ),
            Gap(48.h),

            // Month Usage Widget
            ThisMonthUsage(planResponse: planResponse),
            Gap(32.h),

            // Form Fields
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== MONTH FIELD =====
                AppTextField(
                  label: 'Plan Month',
                  hint: 'Select month',
                  controller: addPlanCubit.monthController,
                  readOnly: true,
                  onTap: () {
                    showCupertinoDatePickerFlexible(
                      isBOD: false,
                      context: context,
                      controller: addPlanCubit.monthController,
                      initialDateIso: addPlanCubit.monthForApi,
                      onDateSelected: (isoDate) {
                        addPlanCubit.monthForApi = isoDate;
                      },
                    );
                  },
                  validator: (_) => Validators.planMonth(addPlanCubit.monthForApi),
                ),
                Gap(20.h),

                // ===== PLAN TYPE SELECTION =====
                Text(
                  'Choose your plan type',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Gap(12.h),

                // Cost Option (Default)
                RadioListTile<LimitType>(
                  title: const Text("Set your cost (EGP)"),
                  activeColor: AppColors.primaryColor,
                  value: LimitType.cost,
                  groupValue: addPlanCubit.selectedType,
                  onChanged: (value) {
                    setState(() {
                      addPlanCubit.changePlanType(LimitType.cost);
                      // Reset form validation state when switching types
                      widget.formKey.currentState?.reset();
                    });
                  },
                ),
                // Limit Option
                RadioListTile<LimitType>(
                  title: const Text("Set your limit (KWh)"),
                  activeColor: AppColors.primaryColor,
                  value: LimitType.kwh,
                  groupValue: addPlanCubit.selectedType,
                  onChanged: (value) {
                    setState(() {
                      addPlanCubit.changePlanType(LimitType.kwh);
                      // Reset form validation state when switching types
                      widget.formKey.currentState?.reset();
                    });
                  },
                ),
                Gap(20.h),

                // ===== INPUT FIELD (Dynamic based on selection) =====
                if (addPlanCubit.selectedType == LimitType.cost)
                  AppTextField(
                    label: 'Monthly Cost (EGP)',
                    hint: 'e.g. 500',
                    controller: addPlanCubit.costController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) =>
                        Validators.positiveNumber(value, fieldName: 'Cost'),
                  )
                else
                  AppTextField(
                    label: 'Monthly Limit (KWh)',
                    hint: 'e.g. 350',
                    controller: addPlanCubit.limitController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) =>
                        Validators.positiveNumber(value, fieldName: 'Limit'),
                  ),
                Gap(24.h),

                // ===== SUBMIT BUTTON =====
                BlocBuilder<AddPlanCubit, AddPlanState>(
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
                                  context.read<AddPlanCubit>().clearError();
                                  
                                  if (!widget.formKey.currentState!.validate()) {
                                    return;
                                  }
                                  context.read<AddPlanCubit>().submitPlan();
                                },
                          child: Text(
                            'Save Plan',
                            style: Theme.of(context).textTheme.headlineMedium,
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
                Gap(60.h),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
