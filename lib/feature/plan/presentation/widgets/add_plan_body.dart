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
import '../../../home/logic/home/home_cubit.dart';
import '../../data/models/current_plan_response.dart';
import '../../logic/add_plan/add_plan_cubit.dart';
import '../../logic/add_plan/add_plan_state.dart';
import '../../logic/plan/plan_cubit.dart';
import '../../logic/plan/plan_state.dart';
import 'no_active_plan_card.dart';
import 'this_month_usage.dart';

class AddPlanBody extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final CurrentPlanResponse? planResponse;

  const AddPlanBody({super.key, required this.formKey, this.planResponse});

  @override
  State<AddPlanBody> createState() => _AddPlanBodyState();
}

class _AddPlanBodyState extends State<AddPlanBody> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.planResponse == null) {
        context.read<PlanCubit>().getCurrentPlan();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.planResponse != null) {
      return _buildUI(context, widget.planResponse, isLoading: false);
    }

    return BlocBuilder<PlanCubit, PlanState>(
      builder: (context, planState) {
        return planState.maybeWhen(
          success: (planResponse) => _buildUI(context, planResponse, isLoading: false),
          loading: () => _buildUI(context, null, isLoading: true),
          orElse: () => _buildUI(context, null, isLoading: false),
        );
      },
    );
  }

  Widget _buildUI(BuildContext context, CurrentPlanResponse? planResponse, {required bool isLoading}) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
              child: _buildFormContent(context, planResponse, isLoading: isLoading),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormContent(BuildContext context, CurrentPlanResponse? planResponse, {required bool isLoading}) {
    final addPlanCubit = context.read<AddPlanCubit>();
    final bool hasPlan = planResponse != null && planResponse.status != "No Plan";

    return BlocListener<AddPlanCubit, AddPlanState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (plan) {
            CustomSnackBar.showSuccess(context, 'Plan added successfully!');

            getIt<HomeCubit>().getDashboard();
            context.read<PlanCubit>().getCurrentPlan();

            Future.delayed(const Duration(seconds: 1), () {
              if (mounted && GoRouter.of(context).canPop()) {
                GoRouter.of(context).pop();
              }
            });
          },
          error: (message) {},
        );
      },
      child: Form(
        key: widget.formKey,
        child: Column(
          children: [
            const CustomAppBar(label: 'Add Plan', showBackIcon: true, isPlanScreen: false),

            Gap(20.h),
            if (isLoading || hasPlan) ...[
              SizedBox(
                width: double.infinity,
                child: Skeletonizer(
                  enabled: isLoading,
                  child: ThisMonthUsage(planResponse: planResponse),
                ),
              ),
            ] else ...[
             NoActivePlanCard()
            ],
            Gap(32.h),
            /// 🔥 Form
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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

                Text('Choose your plan type', style: Theme.of(context).textTheme.headlineSmall),

                Gap(12.h),

                RadioListTile<LimitType>(
                  title: const Text("Set your cost (EGP)"),
                  activeColor: AppColors.primaryColor,
                  value: LimitType.cost,
                  groupValue: addPlanCubit.selectedType,
                  onChanged: (value) {
                    setState(() {
                      addPlanCubit.changePlanType(LimitType.cost);
                      widget.formKey.currentState?.reset();
                    });
                  },
                ),

                RadioListTile<LimitType>(
                  title: const Text("Set your limit (KWh)"),
                  activeColor: AppColors.primaryColor,
                  value: LimitType.kwh,
                  groupValue: addPlanCubit.selectedType,
                  onChanged: (value) {
                    setState(() {
                      addPlanCubit.changePlanType(LimitType.kwh);
                      widget.formKey.currentState?.reset();
                    });
                  },
                ),

                Gap(20.h),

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

                Gap(24.h),

                BlocBuilder<AddPlanCubit, AddPlanState>(
                  builder: (context, state) {
                    final isSubmitting = state.maybeWhen(loading: () => true, orElse: () => false);

                    final errorMessage = state.maybeWhen(error: (m) => m, orElse: () => null);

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
                          child: Text('Save Plan', style: Theme.of(context).textTheme.headlineMedium),
                        ),

                        if (errorMessage != null) ...[Gap(12.h), ErrorText(message: errorMessage)],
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
