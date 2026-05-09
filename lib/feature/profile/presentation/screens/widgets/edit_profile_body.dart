import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/helper/functions/show_cupertino_date_picker.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../core/widgets/app_Text_field.dart';
import '../../../../../core/widgets/custom_app_bar.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/error_text.dart';
import '../../../logic/update_profile_cubit/edit_profile_cubit.dart';
import '../../../logic/update_profile_cubit/edit_profile_state.dart';

class EditProfileBody extends StatelessWidget {
  const EditProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditProfileCubit>();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const CustomAppBar(label: 'Edit Profile'),
            SizedBox(height: 8.h),
            Form(
              key: cubit.formKey,
              child: Column(
                children: [
                  Gap(32.h),

                  /// First & Last Name
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          label: "Full Name",
                          controller: cubit.nameController,
                          validator: (value) => Validators.name(value),
                        ),
                      ),
                    ],
                  ),
                  Gap(16.h),

                  /// Username
                  AppTextField(
                    label: "User Name",
                    controller: cubit.usernameController,
                    validator: (value) => Validators.userName(value),
                  ),
                  Gap(16.h),

                  /// Phone
                  AppTextField(
                    label: "Phone Number",
                    controller: cubit.phoneController,
                    validator: (value) => Validators.phone(value),
                    keyboardType: TextInputType.phone,
                  ),
                  Gap(16.h),

                  /// Email
                  AppTextField(
                    label: "Email",
                    controller: cubit.emailController,
                    validator: (value) => Validators.email(value),
                  ),
                  Gap(16.h),
                  AppTextField(
                    label: "Address",
                    controller: cubit.addressController,
                    validator: (value) => Validators.address(value),
                  ),
                  Gap(16.h),

                  /// Date of Birth
                  AppTextField(
                    label: "Date of Birth",
                    controller: cubit.dobController,
                    readOnly: true,
                    onTap: () {
                      showCupertinoDatePickerFlexible(
                        context: context,
                        controller: cubit.dobController,
                        initialDateIso: cubit.dobForApi,
                        onDateSelected: (isoDate) {
                          cubit.dobForApi = isoDate;
                        },
                      );
                    },
                    validator: (_) => Validators.dateOfBirth(cubit.dobForApi),
                  ),
                  Gap(24.h),
                  BlocConsumer<EditProfileCubit, EditProfileState>(
                    listener: (context, state) {
                      state.maybeWhen(
                       success: (user, message) => context.pop(user),
                        orElse: () {},
                      );
                    },
                    builder: (context, state) {
                      final isLoading = state.maybeWhen(
                        loading: () => true,
                        orElse: () => false,
                      );

                      final errorMessage = state.maybeWhen(
                        error: (message, user) => message,
                        orElse: () => null,
                      );

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomButton(
                            isLoading: isLoading,
                            expand: true,
                            onPressed: isLoading
                                ? null
                                : () {
                                    cubit.resetState();
                                    cubit.updateProfile();
                                  },
                            child: Text(
                              "Update Profile",
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ),

                          if (errorMessage != null) ...[
                            Gap(12.h),
                            ErrorText(message: errorMessage),
                          ],
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
