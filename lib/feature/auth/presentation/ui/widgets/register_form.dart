import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/helper/functions/show_custom_date_picker.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../logic/register_cubit/register_cubit.dart';
import '../../cubit/register_form/register_form_cubit.dart';
import 'gender_selector.dart';
import '../../../../../core/utils/validators.dart';
import 'terms_check_box.dart';

class RegisterForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final bool showTermsError;

  const RegisterForm({
    super.key,
    required this.formKey,
    required this.showTermsError,
  });

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final FocusNode nameFocus = FocusNode();
  final FocusNode usernameFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();
  final FocusNode dobFocus = FocusNode();
  final FocusNode addressFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  final FocusNode confirmPasswordFocus = FocusNode();

  @override
  void dispose() {
    nameFocus.dispose();
    usernameFocus.dispose();
    emailFocus.dispose();
    phoneFocus.dispose();
    dobFocus.dispose();
    addressFocus.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          Gap(32.h),

          /// NAME
          AppTextField(
            label: "Full Name",
            hint: "Enter your name",
            controller: cubit.nameController,
            validator: (value) => Validators.name(value),
            textInputAction: TextInputAction.next,
            focusNode: nameFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(usernameFocus);
            },
          ),
          Gap(16.h),

          /// USERNAME
          AppTextField(
            label: "User Name",
            hint: "Enter your user name",
            controller: cubit.usernameController,
            validator: (value) => Validators.userName(value),
            textInputAction: TextInputAction.next,
            focusNode: usernameFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(emailFocus);
            },
          ),
          Gap(16.h),

          /// EMAIL
          AppTextField(
            label: "Email",
            hint: "Example@gmail.com",
            controller: cubit.emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) => Validators.email(value),
            textInputAction: TextInputAction.next,
            focusNode: emailFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(phoneFocus);
            },
          ),
          Gap(16.h),

          /// PHONE
          AppTextField(
            label: "Phone",
            hint: "Enter your phone",
            controller: cubit.phoneController,
            keyboardType: TextInputType.phone,
            validator: (value) => Validators.phone(value),
            textInputAction: TextInputAction.next,
            focusNode: phoneFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(addressFocus);
            },
          ),
          Gap(16.h),

          /// ADDRESS
          AppTextField(
            label: "Address",
            hint: "Enter your Address",
            controller: cubit.addressController,
            validator: (value) => Validators.address(value),
            textInputAction: TextInputAction.next,
            focusNode: addressFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(dobFocus);
            },
          ),
          Gap(16.h),

          /// DATE OF BIRTH
          AppTextField(
            label: "Date of Birth",
            hint: "DD/MM/YYYY",
            controller: cubit.dateOfBirthController,
            readOnly: true,
            onTap: () {
              showCustomDatePicker(
                context: context,
                controller: cubit.dateOfBirthController,
                title: 'Date of Birth',
                initialDateIso: cubit.dateOfBirthForApi,
                yearsBack: 70,
                yearsForward: 0,
                onDateSelected: (date) {
                  cubit.dateOfBirthForApi = date;
                  setState(() {}); 
                },
              );
            },
            validator: (_) => Validators.dateOfBirth(cubit.dateOfBirthForApi),
            focusNode: dobFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(passwordFocus);
            },
          ),
          Gap(16.h),

          /// PASSWORD
          AppTextField(
            label: "Password",
            isPassword: true,
            hint: "Password",
            controller: cubit.passwordController,
            validator: (value) => Validators.password(value),
            textInputAction: TextInputAction.next,
            focusNode: passwordFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(confirmPasswordFocus);
            },
          ),
          Gap(16.h),

          /// CONFIRM PASSWORD
          AppTextField(
            label: "Confirm Password",
            isPassword: true,
            hint: "Confirm Password",
            controller: cubit.confirmPasswordController,
            validator: (value) => Validators.confirmPassWord(
              value,
              cubit.passwordController.text,
            ),
            textInputAction: TextInputAction.done,
            focusNode: confirmPasswordFocus,
            onFieldSubmitted: (_) {
              FocusScope.of(context).unfocus();
            },
          ),
          Gap(16.h),

          /// GENDER
          BlocBuilder<RegisterFormCubit, RegisterFormState>(
            builder: (context, state) {
              final selectedGender =
                  (state as RegisterFormInitial).selectedGender;

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GenderSelector(
                      title: 'Male',
                      value: Gender.male,
                      selectedGender: selectedGender,
                      onChanged: (Gender gender) {
                        context.read<RegisterFormCubit>().changeGender(gender);
                        cubit.selectedGender = gender;
                      },
                    ),
                  ),
                  Gap(10.w),
                  Expanded(
                    child: GenderSelector(
                      title: 'Female',
                      value: Gender.female,
                      selectedGender: selectedGender,
                      onChanged: (Gender gender) {
                        context.read<RegisterFormCubit>().changeGender(gender);
                        cubit.selectedGender = gender;
                      },
                    ),
                  ),
                ],
              );
            },
          ),
          Gap(16.h),

          /// TERMS CHECKBOX
          TermsCheckbox(
            value: cubit.isTermsAccepted,
            showError: widget.showTermsError && !cubit.isTermsAccepted,
            onChanged: (checked) {
              cubit.changeTerms(checked);
              setState(() {});
            },
          ),
          Gap(24.h),
        ],
      ),
    );
  }
}
