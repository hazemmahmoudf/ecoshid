// ignore_for_file: use_build_context_synchronously

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/helper/notification_service.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/widgets/error_text.dart';
import '../../../data/model/login_request_body.dart';
import '../../../logic/login_cubit/auth_cubit.dart';
import '../../../logic/login_cubit/auth_state.dart';

// Request notification permissions and register token after login
Future<void> _requestNotificationPermissions() async {
  final notificationService = NotificationService();
  await notificationService.requestPermissionsAndRegisterToken();
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    final extra = GoRouterState.of(context).extra;

    String? resetMessage;

    if (extra != null) {
      if (extra is Map<String, dynamic>) {
        resetMessage = extra['resetDone'] == true ? "Reset done" : null;
      } else if (extra is String) {
        resetMessage = extra;
      }
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (resetMessage != null) {
        cubit.emailController.clear();
        cubit.passwordController.clear();
        cubit.resetState();
      }
    });

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) async {
        state.maybeWhen(
          success: (role) async {
            CustomSnackBar.showSuccess(
              context,
              "Welcome back! Login successful 🎉",
            );
            // Request notification permissions and register FCM token after successful login
            await _requestNotificationPermissions();
            // Small delay to ensure permission dialog has time to show
            await Future.delayed(const Duration(milliseconds: 500));

            // Redirect to MainLayout
            if (role != 'admin') {
              context.pushReplacement(
                Routes.mainLayout,
                extra: {'initialIndex': 0, 'fromLogin': true},
              );
            } else if (role == 'admin') {
              context.go(Routes.adminHome);
            }
          },
          orElse: () {},
        );
      },
      child: Form(
        key: cubit.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(32.h),
            AppTextField(
              label: "Email",
              hint: "Example@gmail.com",
              controller: cubit.emailController,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
            ),
            Gap(16.h),
            AppTextField(
              label: "Password",
              hint: "Enter Your Password",
              isPassword: true,
              textInputAction: TextInputAction.done,
              controller: cubit.passwordController,
              validator: Validators.loginPassword,
            ),
            Gap(16.h),
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                context.push(Routes.forgotPassword);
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

            /// Login Button + Loading
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                );

                return CustomButton(
                  isLoading: isLoading,
                  onPressed: () {
                    cubit.resetState();
                    if (cubit.formKey.currentState!.validate()) {
                      HapticFeedback.lightImpact();
                      cubit.login(
                        LoginRequestBody(
                          email: cubit.emailController.text.trim(),
                          password: cubit.passwordController.text,
                        ),
                      );
                    }
                  },
                  child: Text(
                    "Sign in",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                );
              },
            ),

            Gap(12.h),

            /// Error message
            BlocBuilder<AuthCubit, AuthState>(
              buildWhen: (prev, curr) => prev != curr,
              builder: (context, state) {
                return state.when(
                  initial: () => const SizedBox.shrink(),
                  loading: () => const SizedBox.shrink(),
                  success: (_) => const SizedBox.shrink(),
                  error: (message) => ErrorText(message: message),
                );
              },
            ),
            Gap(16.h),
          ],
        ),
      ),
    );
  }
}
