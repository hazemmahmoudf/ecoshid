import 'package:auto_size_text/auto_size_text.dart';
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
  final focus1 = FocusNode();
  final focus2 = FocusNode();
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
            focusNode: focus1,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(focus2);
            },
          ),

          Gap(16.h),
          AppTextField(
            label: "Password",
            focusNode: focus2,
            textInputAction: TextInputAction.done,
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

              if (key.currentState!.validate()) {
                HapticFeedback.heavyImpact();
                context.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
              }
            },
            child: AutoSizeText(
              "Sign in",
              style: Theme.of(context).textTheme.labelLarge,
              minFontSize: 10,
              maxLines: 15,
            ),
          ),
        ],
      ),
    );
  }
}
