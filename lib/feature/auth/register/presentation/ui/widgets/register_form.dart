import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/widgets/app_Text_field.dart';
import '../../../../../../core/widgets/app_button.dart';
import '../../cubit/register_cubit.dart';
import 'gender_selector.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(32.h),
        AppTextField(label: "Full Name",hint: "Enter your name",),
        Gap(16.h),
        AppTextField(label: "Email",hint: "Example@gmail.com",),
        Gap(16.h),
        AppTextField(label: "Phone",hint: "Enter your phone",),
        Gap(16.h),
        AppTextField(label: "Address",hint: "Enter your Address",),
        Gap(16.h),
        AppTextField(label: "Person id",hint: "Enter your Personal id",),
        Gap(16.h),
        AppTextField(label: "Password", isPassword: true,hint: "Password",),
        Gap(16.h),
        AppTextField(label: "Confirm Password", isPassword: true,hint: "Password",),
        Gap(16.h),
        BlocBuilder<RegisterCubit, RegisterState>(
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GenderSelector(
                  title: 'Male',
                  value: Gender.male,
                  selectedGender:(state as RegisterInitial).selectedGender,
                  onChanged: (Gender p1) {
                    context.read<RegisterCubit>().changeGender(p1);
                  },
                ),
                GenderSelector(
                  title: 'Female',
                  value: Gender.female,
                  selectedGender: state.selectedGender,
                  onChanged: (Gender p1) {
                    context.read<RegisterCubit>().changeGender(p1);
                  },
                ),
              ],
            );
          },
        ),
        Gap(32.h),
        AppButton(text: "Signup", onPressed: (){}, borderRadius: 16.r,height: 48.h,),
        Gap(100.h),
      ],
    );
  }
}
