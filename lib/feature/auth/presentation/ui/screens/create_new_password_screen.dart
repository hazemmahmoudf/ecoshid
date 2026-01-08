import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../widgets/create_password_form.dart';
import '../widgets/header_forgot.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HeaderForgot(onTap: (){
                    context.pushNamedAndRemoveUntil(AppRoutes.login,(_)=>false);
                  },title: 'Create New password', des: 'This password should be different from the previous password.',)
                 , const CreatePasswordForm(),
                  Gap(50.h)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
