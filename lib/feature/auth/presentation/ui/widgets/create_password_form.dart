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

 
class CreatePasswordForm extends StatefulWidget {
  const CreatePasswordForm({super.key});

  @override
  State<CreatePasswordForm> createState() => _CreatePasswordFormState();
}

class _CreatePasswordFormState extends State<CreatePasswordForm> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  FocusNode focusPassWord=FocusNode();
  FocusNode focusConfirm=FocusNode();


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
    final s = state as NewPasswordInitial;
      final bool allValid = s.isLengthOk && s.hasNumber && s.hasUppercase && s.passwordsMatch;
    return Column(
      children: [
        Gap(24.h),
        AppTextField(label: "PassWord",hint: "Enter the new password",
          controller: _passwordController,
          focusNode: focusPassWord,
          textInputAction: TextInputAction.next,
          onFieldSubmitted: (_){
          FocusScope.of(context).requestFocus(focusConfirm);
          },
          onChanged: (value){
          context.read<NewPasswordCubit>().checkPassword(value.trim());
        },),
        Gap(24.h),
        AppTextField(label: "Confirm Password",hint: "Enter the confirm password",
          controller: _confirmController,

          focusNode: focusConfirm,
          textInputAction: TextInputAction.done,
          onChanged: (value) {
            context.read<NewPasswordCubit>().checkConfirmPassword(value.trim());
          },),
        Gap(38.h),

     Column(
         children: [

           ValidationItem(isValid: s.isLengthOk,
               showError: s.showError,
               title: "Must be at least 8 characters"),
           Gap(19.h)
           ,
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
           ),         ],


     ),
        Gap(40.h),
       CustomButton( onPressed: allValid
           ? () {
         context.pushNamedAndRemoveUntil(AppRoutes.success, (_) => false);
       }
           : () {
         context.read<NewPasswordCubit>().validateForSubmit();
       },
        child: Text( "Reset password",  style: Theme.of(context).textTheme.labelMedium,),)
      ],
    );
  },
);
  }
}
