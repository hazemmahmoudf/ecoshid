import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'this_month_usage.dart';

class MonthlyPlanBody extends StatelessWidget {
  const MonthlyPlanBody({super.key});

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
                  const CustomAppBar(label: 'Monthly Energy Plan'),
                  SizedBox(height: 48.h),
                  const ThisMonthUsage(),
                  SizedBox(height: 32.h),
                  Column(
                    children: [
                      const AppTextField(
                        label: 'Set your month',
                        hint: 'Set your month',
                      ),
                      SizedBox(height: 16.h),
                      const AppTextField(
                        label: 'Set your limit (KWh)',
                        hint: 'Set your limit',
                      ),
                      SizedBox(height: 16.h),
                      const AppTextField(
                        label: 'Estimated monthly cost',
                        hint: 'Set your cost',
                      ),
                      SizedBox(height: 24.h),
                      CustomButton(
                        onPressed: () {},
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
