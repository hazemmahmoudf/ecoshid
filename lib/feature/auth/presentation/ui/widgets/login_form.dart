import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/widgets/app_text_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  GlobalKey<FormState> key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(32.h),
          AppTextField(
            label: "Email",
            hint: "Example@gmail.com",
            validator: (value) => Validators.email(value),
          ),
          Gap(16.h),
          AppTextField(
            label: "Password",
            isPassword: true,
            hint: "Password",
            validator: (value) => Validators.password(value),
          ),
          Gap(16.h),
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              context.pushNamed(AppRoutes.forgot);
            },
            child: Text(
              "forgot password?",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.primaryColor,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.primaryColor,
              ),
            ),
          ),
          Gap(32.h),
          CustomButton(
            onPressed: () {
              HapticFeedback.heavyImpact();
context.pushNamedAndRemoveUntil(AppRoutes.home , (_)=>false); 
//               if (key.currentState!.validate()) {
//                 HapticFeedback.heavyImpact();
// context.pushNamedAndRemoveUntil(AppRoutes.home, (_)=>false);              }
            },
            child: Text(
              "Sign in",
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }
}
