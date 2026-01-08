import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:ecoshid/feature/profile/presentation/screens/widgets/profile_image_with_edit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/app_background.dart';

class EditProfileBody extends StatelessWidget {
  const EditProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: EdgeInsets.only(top: 24, right: 16, left: 16 , bottom: MediaQuery.of(context).viewInsets.bottom,),
              child: Column(
                children: [
                  const CustomAppBar(label: 'Edit Profile'),
                  SizedBox(height: 24.h),
                  const ProfileImageWithEdit(radius: 80),
                  SizedBox(height: 40.h),
                  const AppTextField(label: 'Full Name', hint: 'Mohamed Ali',fillColor: AppColors.bgCardColor,),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 18.h),
                    child: const AppTextField(
                      label: 'Email',
                      hint: 'mohamedali@gmail.com',
                    fillColor: AppColors.bgCardColor,),
                  ),
                   Padding(
                    padding: EdgeInsets.symmetric(vertical: 18.h),
                    child: const AppTextField(
                      label: 'Phone Number',
                      hint: '01273648522',
                      fillColor: AppColors.bgCardColor,
                    ),
                  ),
                  SizedBox(height: 20.h,),
                  CustomButton(onPressed: (){
                    context.pushNamedAndRemoveUntil(AppRoutes.home, (_)=>false);
                  }, child: Text('Update profile',style: Theme.of(context).textTheme.headlineMedium,))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
