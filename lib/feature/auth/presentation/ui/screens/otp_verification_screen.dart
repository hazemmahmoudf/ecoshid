import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/otp/otp_cubit.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/otp_resend_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 import '../../../../../core/utils/navigator_extentions.dart';
import '../widgets/header_forgot.dart';
import '../widgets/otp_code_field.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: (){
                FocusScope.of(context).unfocus();
        
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   HeaderForgot(
                    title: 'Please Check your Email',
                    des: 'We have sent the code to Example@gmail.com',
                    onTap: (){
                      HapticFeedback.lightImpact();
                      context.pushReplacementNamed(AppRoutes.forgot);
                    },
                  ),
                  const OtpCodeField(),
                 const OtpResendSection(),
                  CustomButton(onPressed: (){
                    HapticFeedback.lightImpact();
                    context.read<OtpCubit>().validateForSubmit(context);
                  }, child: Text('Verification' ,  style: Theme.of(context).textTheme.labelMedium,)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}