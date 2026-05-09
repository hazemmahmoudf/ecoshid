// ignore_for_file: avoid_print, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/widgets/app_Text_field.dart';
import '../../../../../core/widgets/app_background.dart';
import '../../../../../core/widgets/custom_app_bar.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../logic/add_plan/add_plan_cubit.dart';
class EditPlanBody extends StatefulWidget {
  const EditPlanBody({super.key});

  @override
  State<EditPlanBody> createState() => _EditPlanBodyState();
}

class _EditPlanBodyState extends State<EditPlanBody> {
  LimitType? selectedType;
  TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
              child: Column(
                children: [
                  const CustomAppBar(label: 'Edit Plan'),
                  SizedBox(height: 32.h),
                  Column(
                    children: [
                      const AppTextField( label: 'Set your month', hint: '2026-05-01', ),
                      RadioListTile<LimitType>(
                        title: const Text("Set your limit (Kwh)"),
                        value: LimitType.kwh,
                        groupValue: selectedType,
                        onChanged: (value) {
                          setState(() {
                            selectedType = value;
                            controller.clear();
                          });
                        },
                      ),

                      RadioListTile<LimitType>(
                        title: const Text("Set cost (EGP)"),
                        value: LimitType.cost,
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
                          label: selectedType == LimitType.kwh
                              ? 'Enter Kwh'
                              : 'Enter Cost (EGP)',
                          hint: selectedType == LimitType.kwh
                              ? 'e.g. 150 Kwh'
                              : 'e.g. 500 EGP',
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}