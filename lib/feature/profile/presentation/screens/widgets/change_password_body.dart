// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../core/widgets/app_Text_field.dart';

import '../../../../../core/widgets/custom_app_bar.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_snackbar.dart';
import '../../../../../core/widgets/error_text.dart';
import '../../../../auth/presentation/cubit/new_password_form/new_password_form_cubit.dart';
import '../../../../auth/presentation/ui/widgets/validation_item.dart';
import '../../../logic/change_password_cubit/change_password_cubit.dart';
import '../../../logic/change_password_cubit/change_password_state.dart';

class ChangePasswordBody extends StatefulWidget {
  const ChangePasswordBody({super.key});

  @override
  State<ChangePasswordBody> createState() => _ChangePasswordBodyState();
}

class _ChangePasswordBodyState extends State<ChangePasswordBody> {
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmPasswordFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChangePasswordCubit>();
    final newPasswordCubit = context.read<NewPasswordFormCubit>();

    return SingleChildScrollView(
      child: Form(
        key: cubit.formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const CustomAppBar(label: 'Change Password'),
              SizedBox(height: 30.h),

              // Current Password
              AppTextField(
                label: "Current Password",
                hint: "Enter Your Password",
                isPassword: true,
                controller: cubit.currentPasswordController,
                validator: (value) => Validators.loginPassword(value),
              ),
              Gap(16.h),

              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(AppRouter.kForgot);
                },
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Forgot password?",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.primaryColor,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
              Gap(24.h),

              // New Password
              AppTextField(
                label: "New Password",
                hint: "Enter the new password",
                isPassword: true,
                textInputAction: TextInputAction.next,
                controller: cubit.newPasswordController,
                onChanged: (value) {
                  newPasswordCubit.checkPassword(value.trim());
                  newPasswordCubit.validateForSubmit();
                },
                onFieldSubmitted: (value) {
                  _passwordFocusNode.unfocus();
                  FocusScope.of(context).requestFocus(_confirmPasswordFocusNode);
                },
              ),
              Gap(24.h),

              // Confirm Password
              AppTextField(
                focusNode: _confirmPasswordFocusNode,
                label: "Confirm Password",
                hint: "Enter the confirm password",
                isPassword: true,
                controller: cubit.confirmPasswordController,
                textInputAction: TextInputAction.done,
                onChanged: (value) {
                  newPasswordCubit.checkConfirmPassword(value.trim());
                },
              ),
              Gap(24.h),

              /// Validation items
              BlocBuilder<NewPasswordFormCubit, NewPasswordFormState>(
                builder: (context, state) {
                  final s = state as NewPasswordFormInitial;
                  return Column(
                    children: [
                      ValidationItem(
                        isValid: s.isLengthOk,
                        showError: s.showError,
                        title: "Must be at least 8 characters",
                      ),
                      Gap(12.h),
                      ValidationItem(
                        isValid: s.hasNumber,
                        showError: s.showError,
                        title: "Must contain at least 1 number",
                      ),
                      Gap(12.h),
                      ValidationItem(
                        isValid: s.hasUppercase,
                        showError: s.showError,
                        title: "Must contain at least 1 uppercase letter",
                      ),
                      Gap(12.h),
                      ValidationItem(
                        isValid: s.passwordsMatch,
                        showError: s.showError,
                        title: "Must match the password above",
                      ),
                    ],
                  );
                },
              ),
              Gap(32.h),

              // Change Password Button
              BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (response) async {
                      context.go(AppRouter.kLogin);
                      CustomSnackBar.showSuccess(
                        context,
                      response.message ?? "Password changed successfully",
                      );
                    },
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  final isLoading = state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  );

                  final errorMessage = state.maybeWhen(
                    error: (message) => message,
                    orElse: () => null,
                  );

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomButton(
                        isLoading: isLoading,
                        onPressed: () {
                          cubit.resetState();
                          final formState =
                              newPasswordCubit.state as NewPasswordFormInitial;
                          final allValid =
                              formState.isLengthOk &&
                              formState.hasNumber &&
                              formState.hasUppercase &&
                              formState.passwordsMatch;

                          if (allValid &&
                              cubit.formKey.currentState!.validate()) {
                            cubit.changePassword();
                          } else {
                            newPasswordCubit.validateForSubmit();
                          }
                        },
                        child: Text(
                          "Change Password",
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ),

                      if (errorMessage != null) ...[
                        Gap(12.h),
                        ErrorText(message: errorMessage),
                      ],
                    ],
                  );
                },
              ),
              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}
