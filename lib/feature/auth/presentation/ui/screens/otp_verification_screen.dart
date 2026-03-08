
  // ignore_for_file: use_build_context_synchronously
  
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/otp_resend_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/error_text.dart';
import '../../../logic/reset_code_cubit/reset_code_cubit.dart';
import '../../../logic/reset_code_cubit/reset_code_state.dart';
import '../../cubit/otp_form/otp_form_cubit.dart';
import '../widgets/header_forgot.dart';
import '../widgets/otp_code_field.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final email =
        GoRouterState.of(context).extra as String? ?? "example@gmail.com";

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: BlocListener<ResetCodeCubit, ResetCodeState>(
                listener: (context, state) {
                  state.when(
                    initial: () {},
                    loading: () {},
                    success: (response) {
                      Future.microtask(() {
                        context.go(AppRouter.kResetPassword, extra: email);
                      });
                    },
                    error: (message) {},

                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeaderForgot(
                      title: 'Please check your email or spam\nfolder',
                      des: 'We have sent the code to $email',
                      onTap: () {
                        context.pop();
                      },
                    ),
                    OtpCodeField(controller: otpController),
                    OtpResendSection(
                      email: email,
                      onResend: () {
                        otpController.clear();
                        context.read<OtpFormCubit>().updateOtp("");
                      },
                    ),

                    BlocBuilder<ResetCodeCubit, ResetCodeState>(
                      builder: (context, state) {
                        final bool isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );

                        final String? errorMessage = state.maybeWhen(
                          error: (msg) => msg,
                          orElse: () => null,
                        );
                        return Column(
                          children: [
                            CustomButton(
                              isLoading: isLoading,
                              onPressed: () {
                                context.read<ResetCodeCubit>().resetState();
                                final otpCubit = context.read<OtpFormCubit>();
                                if (otpCubit.otpCode.length == 4) {
                                  context.read<ResetCodeCubit>().verifyCode(
                                    otpCubit.otpCode,
                                  );
                                } else {
                                  otpCubit.validateForSubmit();
                                }
                              },
                              child: Text(
                                'Verification',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                            ),

                            if (errorMessage != null) ...[
                              SizedBox(height: 12.h),
                             ErrorText(message: errorMessage),
                            ],
                          ],
                        );
                      },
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
