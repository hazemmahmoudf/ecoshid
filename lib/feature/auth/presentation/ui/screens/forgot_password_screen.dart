import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
 import '../widgets/header_forgot.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  GlobalKey<FormState> key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Form(
              key: key,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HeaderForgot(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.pushReplacementNamed(AppRoutes.login);
                      },
                      title: 'Forget Password',
                      des:
                          "Enter the email address with your account and \nwe'll send an email with confirmation to reset \nyour password",
                    ),
                    Gap(24.h),
                    AppTextField(
                      label: "Email",
                      hint: "Example@gmail.com",
                      validator: (value) => Validators.email(value),
                    ),
                    Gap(40.h),
                    CustomButton(
                      onPressed: () {
                        if (key.currentState!.validate()) {
                          context.pushNamed(
                            AppRoutes.otp,
                        
                          );
                        }
                      },
                      child: Text(
                        'Send Code',
                         style: Theme.of(context).textTheme.labelLarge,
                      ),  
                      ),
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
