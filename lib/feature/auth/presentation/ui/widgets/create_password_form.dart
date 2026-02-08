import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/widgets/app_text_field.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/new_password/new_password_cubit.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/validation_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../cubit/new_password/new_password_state.dart';

class CreatePasswordForm extends StatefulWidget {
  const CreatePasswordForm({super.key});

  @override
  State<CreatePasswordForm> createState() => _CreatePasswordFormState();
}

class _CreatePasswordFormState extends State<CreatePasswordForm> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  FocusNode focusPassWord = FocusNode();
  FocusNode focusConfirm = FocusNode();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewPasswordCubit, NewPasswordState>(
      builder: (context, state) {
        final bool allValid =
            state.isLengthOk &&
            state.hasNumber &&
            state.hasUppercase &&
            state.passwordsMatch;
        return Column(
          children: [
            Gap(24.h),
            AppTextField(
              label: "PassWord",
              hint: "Enter the new password",
              controller: _passwordController,
              focusNode: focusPassWord,
              textInputAction: TextInputAction.next,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(focusConfirm);
              },
              onChanged: (value) {
                context.read<NewPasswordCubit>().checkPassword(value.trim());
              },
            ),
            Gap(24.h),
            AppTextField(
              label: "Confirm Password",
              hint: "Enter the confirm password",
              controller: _confirmController,

              focusNode: focusConfirm,
              textInputAction: TextInputAction.done,
              onChanged: (value) {
                context.read<NewPasswordCubit>().checkConfirmPassword(
                  value.trim(),
                );
              },
            ),
            Gap(38.h),

            Column(
              children: [
                ValidationItem(
                  isValid: state.isLengthOk,
                  showError: state.showError,
                  title: "Must be at least 8 characters",
                ),
                Gap(19.h),
                ValidationItem(
                  isValid: state.hasNumber,
                  showError: state.showError,
                  title: "Must contain at least 1 number",
                ),
                Gap(19.h),
                ValidationItem(
                  isValid: state.hasUppercase,
                  showError: state.showError,
                  title: "Must contain at least 1 uppercase letter",
                ),
                Gap(19.h),
                ValidationItem(
                  isValid: state.passwordsMatch,
                  showError: state.showError,
                  title: "Must match the password above",
                ),
              ],
            ),
            Gap(40.h),
            CustomButton(
              onPressed: allValid
                  ? () {
                      context.pushNamedAndRemoveUntil(
                        AppRoutes.success,
                        (_) => false,
                      );
                    }
                  : () {
                      context.read<NewPasswordCubit>().validateForSubmit();
                    },
              child: Text(
                "Reset password",
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          ],
        );
      },
    );
  }
}
