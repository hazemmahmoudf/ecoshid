import 'package:ecoshid/core/widgets/app_text_field.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/validation_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/error_text.dart';
import '../../../logic/reset_password_cubit/reset_password_cubit.dart';
import '../../../logic/reset_password_cubit/reset_password_state.dart';
import '../../cubit/new_password_form/new_password_form_cubit.dart';

class CreatePasswordForm extends StatefulWidget {
  const CreatePasswordForm({super.key});

  @override
  State<CreatePasswordForm> createState() => _CreatePasswordFormState();
}

class _CreatePasswordFormState extends State<CreatePasswordForm> {
  FocusNode focusPassWord = FocusNode();
  FocusNode focusConfirm = FocusNode();

  @override
  Widget build(BuildContext context) {
    final resetCubit = context.read<ResetPasswordCubit>();
    final email = GoRouterState.of(context).extra as String? ?? "";

    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (data) {
            context.go(AppRouter.kSuccess);
          },
        );
      },
      child: BlocBuilder<NewPasswordFormCubit, NewPasswordFormState>(
        builder: (context, formState) {
          final s = formState as NewPasswordFormInitial;

          final bool allValid =
              s.isLengthOk && s.hasNumber && s.hasUppercase && s.passwordsMatch;

          return BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
            builder: (context, resetState) {
              final bool isLoading = resetState is Loading;
              final String? errorMessage = resetState is Error
                  ? resetState.message
                  : null;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Gap(24.h),

                  /// Password
                  AppTextField(
                    isPassword: true,
                    label: "Password",
                    hint: "Enter the new password",
                    controller: resetCubit.passwordController,
                    focusNode: focusPassWord,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(focusConfirm);
                    },
                    onChanged: (value) {
                      context.read<NewPasswordFormCubit>().checkPassword(
                        value.trim(),
                      );
                    },
                  ),

                  Gap(24.h),

                  /// Confirm Password
                  AppTextField(
                    label: "Confirm Password",
                    hint: "Enter the confirm password",
                    isPassword: true,
                    controller: resetCubit.confirmPasswordController,
                    focusNode: focusConfirm,
                    textInputAction: TextInputAction.done,
                    onChanged: (value) {
                      context.read<NewPasswordFormCubit>().checkConfirmPassword(
                        value.trim(),
                      );
                    },
                  ),

                  Gap(38.h),

                  /// Validation items
                  Column(
                    children: [
                      ValidationItem(
                        isValid: s.isLengthOk,
                        showError: s.showError,
                        title: "Must be at least 8 characters",
                      ),
                      Gap(19.h),
                      ValidationItem(
                        isValid: s.hasNumber,
                        showError: s.showError,
                        title: "Must contain at least 1 number",
                      ),
                      Gap(19.h),
                      ValidationItem(
                        isValid: s.hasUppercase,
                        showError: s.showError,
                        title: "Must contain at least 1 uppercase letter",
                      ),
                      Gap(19.h),
                      ValidationItem(
                        isValid: s.passwordsMatch,
                        showError: s.showError,
                        title: "Must match the password above",
                      ),
                    ],
                  ),

                  Gap(40.h),

                  /// Reset button
                  CustomButton(
                    isLoading: isLoading, 
                    onPressed: allValid && !isLoading
                        ? () {
                          context.read<ResetPasswordCubit>().resetState();
                            if (email.isEmpty || !email.contains('@')) {
                              context
                                  .read<ResetPasswordCubit>()
                                  .emitEmailError();
                              return;
                            }

                            context.read<ResetPasswordCubit>().resetPassword(
                              email: email,
                            );
                          }
                        : () {
                            context
                                .read<NewPasswordFormCubit>()
                                .validateForSubmit();
                          },

                    child: Text(
                      "Reset password",
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),

                  /// Error message under button
                  if (errorMessage != null) ...[
                    Gap(12.h),
                   ErrorText(message: errorMessage),
                  ],
                ],
              );
            },
          );
        },
      ),
    );
  }
}
