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
import '../../../../../core/helper/functions/show_custom_date_picker.dart';
import '../../../../../core/utils/validators.dart';
import '../../../home/logic/home/home_cubit.dart';
import '../../data/models/current_plan_response.dart';
import '../../logic/add_plan/add_plan_cubit.dart';
import '../../logic/add_plan/add_plan_state.dart';
import '../../logic/plan/plan_cubit.dart';
import '../../logic/plan/plan_state.dart';
import 'this_month_usage.dart';

class AddPlanBody extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final CurrentPlanResponse? planResponse;

  const AddPlanBody({
    super.key,
    required this.formKey,
    this.planResponse,
  });

  @override
  State<AddPlanBody> createState() => _AddPlanBodyState();
}

class _AddPlanBodyState extends State<AddPlanBody> {
  @override
  Widget build(BuildContext context) {
    if (widget.planResponse != null) {
      return _buildUI(
        context,
        widget.planResponse,
        isLoading: false,
      );
    }

    return BlocBuilder<PlanCubit, PlanState>(
      builder: (context, planState) {
        return planState.maybeWhen(
          success: (planResponse) => _buildUI(
            context,
            planResponse,
            isLoading: false,
          ),
          loading: () => _buildUI(
            context,
            null,
            isLoading: true,
          ),
          orElse: () => _buildUI(
            context,
            null,
            isLoading: false,
          ),
        );
      },
    );
  }

  Widget _buildUI(
    BuildContext context,
    CurrentPlanResponse? planResponse, {
    required bool isLoading,
  }) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _buildFormContent(
                context,
                planResponse,
                isLoading: isLoading,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormContent(
    BuildContext context,
    CurrentPlanResponse? planResponse, {
    required bool isLoading,
  }) {
    final addPlanCubit = context.read<AddPlanCubit>();

    final bool hasPlan = planResponse != null && planResponse.status != "No Plan";
    final bool shouldShowUsage = isLoading || hasPlan;

    return BlocListener<AddPlanCubit, AddPlanState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (plan) {
            CustomSnackBar.showSuccess(context, 'Plan added successfully!');
            getIt<HomeCubit>().getDashboard();
            context.read<PlanCubit>().getCurrentPlan();
            final navigator = GoRouter.of(context);
            final isMounted = mounted;

            Future.delayed(const Duration(milliseconds: 600), () {
              if (!isMounted) return;
              if (navigator.canPop()) {
                navigator.pop();
              }
            });
          },
          error: (message) {},
        );
      },
      child: Form(
        key: widget.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomAppBar(
              label: 'Add Plan',
              showBackIcon: true,
              isPlanScreen: false,
            ),
            Gap(20.h),

            /// USAGE SUMMARY SECTION
            if (shouldShowUsage) ...[
              Skeletonizer(
                enabled: isLoading,
                child: ThisMonthUsage(
                  planResponse: planResponse,
                ),
              ),
              Gap(24.h),
            ],

            /// MAIN FORM CONTAINER
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 1. PLAN MONTH
                AppTextField(
                  label: 'Plan Month',
                  hint: 'Select month',
                  controller: addPlanCubit.monthController,
                  readOnly: true,
                  onTap: () {
                    showCustomDatePicker(
                      context: context,
                      controller: addPlanCubit.monthController,
                      title: 'Select Period',
                      initialDateIso: addPlanCubit.monthForApi,
                      isOnlyFirstFiveDays: true,
                      onDateSelected: (date) {
                        addPlanCubit.monthForApi = date;
                      },
                    );
                  },
                  validator: (_) => Validators.planMonth(
                    addPlanCubit.monthForApi,
                  ),
                ),

                Gap(24.h),

                /// 2. PLAN TYPE SELECTION
                Text(
                  'Plan Type',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.primaryTextColor,
                    fontWeight: FontWeight.w600,
                  ),

                ),
                Gap(12.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildPlanTypeCard(
                        context,
                        title: "Cost",
                        subtitle: "EGP",
                        icon: Icons.payments_outlined,
                        selected: addPlanCubit.selectedType == LimitType.cost,
                        onTap: () {
                          addPlanCubit.changePlanType(LimitType.cost);
                          widget.formKey.currentState?.reset();
                          setState(() {});
                        },
                      ),
                    ),
                    Gap(12.w),
                    Expanded(
                      child: _buildPlanTypeCard(
                        context,
                        title: "Limit",
                        subtitle: "kWh",
                        icon: Icons.bolt_rounded,
                        selected: addPlanCubit.selectedType == LimitType.kwh,
                        onTap: () {
                          addPlanCubit.changePlanType(LimitType.kwh);
                          widget.formKey.currentState?.reset();
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),

                Gap(24.h),

                /// 3. VALUE INPUT
                if (addPlanCubit.selectedType == LimitType.cost)
                  AppTextField(
                    label: 'Monthly Cost (EGP)',
                    hint: 'e.g. 500',
                    controller: addPlanCubit.costController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) => Validators.positiveNumber(value, fieldName: 'Cost'),
                  )
                else
                  AppTextField(
                    label: 'Monthly Limit (KWh)',
                    hint: 'e.g. 350',
                    controller: addPlanCubit.limitController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) => Validators.positiveNumber(value, fieldName: 'Limit'),
                  ),
              ],
            ),

            Gap(32.h),

            /// SUBMIT BUTTON
            BlocBuilder<AddPlanCubit, AddPlanState>(
              builder: (context, state) {
                final isSubmitting = state.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                );

                final errorMessage = state.maybeWhen(
                  error: (m) => m,
                  orElse: () => null,
                );

                return Column(
                  children: [
                    CustomButton(
                      isLoading: isSubmitting,
                      expand: true,
                      onPressed: isSubmitting
                          ? null
                          : () {
                              context.read<AddPlanCubit>().clearError();
                              if (!widget.formKey.currentState!.validate()) {
                                return;
                              }
                              context.read<AddPlanCubit>().submitPlan();
                            },
                      child: Text(
                        'Save Plan',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    if (errorMessage != null) ...[
                      Gap(12.h),
                      ErrorText(message: errorMessage),
                    ],
                  ],
                );
              },
            ),
            Gap(40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanTypeCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: selected ? AppColors.primaryColor.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.03),
          border: Border.all(
            color: selected ? AppColors.primaryColor : Colors.white.withValues(alpha: 0.06),
            width: 1.2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: selected ? AppColors.primaryColor : AppColors.secondaryTextColor,
              size: 24.sp,
            ),
            Gap(8.h),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryTextColor,
                  ),
            ),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 11.sp,
                    color: AppColors.secondaryTextColor,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
