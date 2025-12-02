import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/widgets/app_Text_field.dart';
import '../../../../../../core/widgets/app_button.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(32.h),
        AppTextField(label: "Email",hint: "Example@gmail.com",),
        Gap(16.h),
        AppTextField(label: "Password", isPassword: true,hint: "Password",),
        Gap(16.h),
        Text("forgot password?",style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColors.primaryColor,
          decoration: TextDecoration.underline,
          decorationColor: AppColors.primaryColor
        ),),
        Gap(32.h),
        AppButton(text: "Sign in", onPressed: (){}, borderRadius: 16.r,height: 48.h,),

      ],
    );
  }
}
