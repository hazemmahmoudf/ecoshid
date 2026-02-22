import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/error_text.dart';
import '../../../logic/forget_password_cubit/forget_password_cubit.dart';
import '../../../logic/forget_password_cubit/forget_password_state.dart';
import '../widgets/header_forgot.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgetPasswordCubit>();
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
             child: BlocConsumer<ForgetPasswordCubit, ForgetPasswordState>(
            listener: (context, state) {
              state.whenOrNull(
                success: (message) {
                  context.push(
                    AppRouter.kOtp,
                    extra: cubit.emailController.text,
                  );
                },
              );
            },
              builder: (context, state) {
                return Form(
                  key: cubit.formKey,
                  child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        HeaderForgot(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            context.pop();
                          },
                          title: 'Forget Password',
                          des:
                              "Enter the email address with your account and \nwe'll send an email with confirmation to reset \nyour password",
                        ),
                        Gap(24.h),
                               AppTextField(
                        controller: cubit.emailController,
                        label: "Email",
                        hint: "Example@gmail.com",
                        validator: Validators.email,
                      ),
                        Gap(40.h),
                         /// Button
                      CustomButton(
                        isLoading: state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        ),
                        onPressed: () {
                          cubit.resetState();
                          if (cubit.formKey.currentState!.validate()) {
                            cubit.forgetPassword(
                              email: cubit.emailController.text.trim(),
                            );
                          }
                        },
                        child: Text(
                          'Send Code',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ),

                      /// Error Message
                      state.maybeWhen(
                        error: (msg) => Padding(
                          padding: EdgeInsets.only(top: 12.h),
                          child: ErrorText(message: msg),
                        ),
                        orElse: () => const SizedBox.shrink(),
                      ),
                     ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
