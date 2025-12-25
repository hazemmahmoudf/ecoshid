import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/utils/navigator_extentions.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../cubit/register/register_cubit.dart';
import 'gender_selector.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> key = GlobalKey<FormState>();
  FocusNode focusName=FocusNode();
  FocusNode focusEmail=FocusNode();
  FocusNode focusPhone=FocusNode();
  FocusNode focusAddress=FocusNode();
  FocusNode focusId=FocusNode();
  FocusNode focusPassword=FocusNode();
  FocusNode focusConfirm=FocusNode();
  @override
  void dispose() {
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: Column(
        children: [
          Gap(32.h),
          AppTextField(
            label: "Full Name",
            hint: "Enter your name",
            focusNode: focusName,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_){
              FocusScope.of(context).requestFocus(focusEmail);
            },
            validator: (value) {
              return Validators.name(value);
            },
          ),
          Gap(16.h),
          AppTextField(
            label: "Email",
            hint: "Example@gmail.com",
            focusNode: focusEmail,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_){
              FocusScope.of(context).requestFocus(focusPhone);
            },
            validator: (value) => Validators.email(value),
          ),
          Gap(16.h),
          AppTextField(
            label: "Phone",
            hint: "Enter your phone",
            focusNode: focusPhone,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_){
              FocusScope.of(context).requestFocus(focusAddress);
            },
            validator: (value) => Validators.phone(value),
          ),
          Gap(16.h),
          AppTextField(
            label: "Address",
            hint: "Enter your Address",
            focusNode: focusAddress,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_){
              FocusScope.of(context).requestFocus(focusId);
            },
            validator: (value) => Validators.address(value),
          ),
          Gap(16.h),
          AppTextField(
            label: "Person id",
            hint: "Enter your Personal id",
            focusNode: focusId,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_){
              FocusScope.of(context).requestFocus(focusPassword);
            },
            validator: (value) => Validators.personId(value),
          ),
          Gap(16.h),
          AppTextField(
            label: "Password",
            isPassword: true,
            hint: "Password",
            focusNode: focusPassword,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_){
              FocusScope.of(context).requestFocus(focusConfirm);
            },
            validator: (value) => Validators.password(value),
            controller: password,
          ),
          Gap(16.h),
          AppTextField(
            label: "Confirm Password",
            isPassword: true,
            hint: "Password",
            focusNode: focusConfirm,
            validator: (value) =>
                Validators.confirmPassWord(value, password.text),
          ),
          Gap(16.h),
          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GenderSelector(
                    title: 'Male',
                    value: Gender.male,
                    selectedGender: (state as RegisterInitial).selectedGender,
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
          CustomButton(
            onPressed: () {
              context.read<RegisterCubit>().showBottomLogin(false);
              if (key.currentState!.validate()) {
                HapticFeedback.heavyImpact();
                context.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
              }
            },
            child: Text(
              "Signup",
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          Gap(100.h),
        ],
      ),
    );
  }
}
