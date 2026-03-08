  
  
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../widgets/create_password_form.dart';
import '../widgets/header_forgot.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HeaderForgot(onTap: (){
                    context.pop();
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
