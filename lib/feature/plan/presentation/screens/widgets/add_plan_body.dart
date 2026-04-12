// ignore_for_file: deprecated_member_use, avoid_print

import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'this_month_usage.dart';
import '../../../logic/plan/plan_cubit.dart';
import '../../../logic/plan/plan_state.dart';

enum LimitType { kwh, cost }

class AddPlanBody extends StatefulWidget {
  const AddPlanBody({super.key});

  @override
  State<AddPlanBody> createState() => _AddPlanBodyState();
}

class _AddPlanBodyState extends State<AddPlanBody> {
  LimitType? selectedType = LimitType.cost; // Default selection: "Set Your Cost"
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // CRITICAL: Fetch the current plan data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlanCubit>().getCurrentPlan();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlanCubit, PlanState>(
      builder: (context, planState) {
        return planState.when(
          initial: () {
            print('🔵 PlanCubit State: INITIAL');
            return _buildAddPlanUI(context, null, isLoading: true);
          },
          loading: () {
            print('⏳ PlanCubit State: LOADING');
            return _buildAddPlanUI(context, null, isLoading: true);
          },
          success: (planResponse) {
            print('✅ PlanCubit State: SUCCESS - Data received');
            return _buildAddPlanUI(context, planResponse, isLoading: false);
          },
          error: (message) {
            print('❌ PlanCubit State: ERROR - $message');
            return _buildAddPlanUI(context, null, isLoading: false);
          },
        );
      },
    );
  }

  Widget _buildAddPlanUI(BuildContext context, dynamic planResponse,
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
    return Column(
      children: [
        // Explicit back button with true visibility
        CustomAppBar(
          label: 'Add Plan',
          showBackIcon: true,
          isPlanScreen: false, // Don't show add button on this screen
        ),
        SizedBox(height: 48.h),
        ThisMonthUsage(planResponse: planResponse),
        SizedBox(height: 32.h),
        Column(
          children: [
            const AppTextField(
              label: 'Set your month',
              hint: 'Set your month',
            ),
            SizedBox(height: 20.h),
            // Set Your Cost FIRST (default selected)
            RadioListTile<LimitType>(
              title: const Text("Set your cost (EGP)"),
              value: LimitType.cost,
              groupValue: selectedType,
              onChanged: (value) {
                setState(() {
                  selectedType = value;
                  controller.clear();
                });
              },
            ),
            // Set Your Limit SECOND
            RadioListTile<LimitType>(
              title: const Text("Set your limit (KWh)"),
              value: LimitType.kwh,
              groupValue: selectedType,
              onChanged: (value) {
                setState(() {
                  selectedType = value;
                  controller.clear();
                });
              },
            ),
            SizedBox(height: 20.h),
            if (selectedType != null)
              AppTextField(
                label: selectedType == LimitType.cost
                    ? 'Enter Cost (EGP)'
                    : 'Enter KWh',
                hint: selectedType == LimitType.cost
                    ? 'e.g. 500 EGP'
                    : 'e.g. 150 KWh',
                controller: controller,
              ),
            SizedBox(height: 24.h),
            CustomButton(
              onPressed: () {
                print("Type: $selectedType");
                print("Value: ${controller.text}");
              },
              child: Text(
                'Save Plan',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            SizedBox(height: 48.h),
          ],
        ),
      ],
    );
  }
}
