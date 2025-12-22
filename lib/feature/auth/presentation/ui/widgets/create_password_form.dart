import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/widgets/app_text_field.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/new_password/new_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

 
class CreatePasswordForm extends StatelessWidget {
  const CreatePasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(24.h),
        AppTextField(label: "PassWord",hint: "Enter the new password",onChanged: (value){
          context.read<NewPasswordCubit>().checkPassword(value);
        },),
        Gap(24.h),
        AppTextField(label: "Confirm Password",hint: "Enter the confirm password",),
        Gap(38.h),
       BlocBuilder<NewPasswordCubit, NewPasswordState>(
  builder: (context, state) {
    return Column(
         children: [
           Row(
             children: [
               Container(
                 width: 30.w,
                 height: 30.h,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   border: Border.all(color:(state as NewPasswordInitial).isFirstCondition? Colors.green:Colors.grey, width: 2),
                 ),
                 child:  Center(
                   child: Icon(
                     Icons.check,
                     color: (state).isFirstCondition? Colors.green:Colors.grey,
                     size: 20.sp,
                   ),
                 ),
               ),
               Gap(4.w),
               Text("Must be at least 8 characters",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                 color: (state).isFirstCondition? Colors.green:Colors.grey
               ),)
             ],
           ),
           Gap(19.h)
           ,Row(
             children: [
               Container(
                 width: 30.w,
                 height: 30.h,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   border: Border.all(color:(state).isSecondCondition? Colors.green:Colors.grey, width: 2),
                 ),
                 child:  Center(
                   child: Icon(
                     Icons.check,
                     color: (state).isSecondCondition? Colors.green:Colors.grey,
                     size: 20.sp,
                   ),
                 ),
               ),
               Gap(4.w),
               Text("Must contain at least 1 number",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                 color: (state).isSecondCondition? Colors.green:Colors.grey
               ),)
             ],
           ),
           Gap(19.h),
           Row(
             children: [
               Container(
                 width: 30.w,
                 height: 30.h,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   border: Border.all(color: (state).isThirdCondition? Colors.green:Colors.grey, width: 2),
                 ),
                 child:  Center(
                   child: Icon(
                     Icons.check,
                     color: (state).isThirdCondition? Colors.green:Colors.grey,
                     size: 20.sp,
                   ),
                 ),
               ),
               Gap(4.w),
               Text("Must contain at least 1 uppercase letter",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                 color: (state).isThirdCondition? Colors.green:Colors.grey
               ),)
             ],
           ),
         ],
       );
  },
),
        Gap(40.h),
       CustomButton( onPressed: (){
          context.pushNamedAndRemoveUntil(AppRoutes.success, (_)=>false);
        }, 
        child: Text( "Reset password",  style: Theme.of(context).textTheme.labelMedium,),)
      ],
    );
  }
}
