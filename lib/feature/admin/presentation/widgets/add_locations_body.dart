import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/custom_snackbar.dart';
import '../../logic/add_location_cubit/add_location_cubit.dart';

class AddLocationsBody extends StatefulWidget {
  const AddLocationsBody({super.key});

  @override
  State<AddLocationsBody> createState() => _AddLocationsBodyState();
}

class _AddLocationsBodyState extends State<AddLocationsBody> {
  final TextEditingController locationController = TextEditingController();

  void _handleSubmit(String locationName) {
    if (locationName.isEmpty) {
      CustomSnackBar.showError(context, 'Please add location name');
      return;
    }

    context.read<AddLocationCubit>().addLocation(name: locationName);
  }

  @override
  void dispose() {
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(

              padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 60.h),
              child: BlocListener<AddLocationCubit, AddLocationState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (response) {
                      CustomSnackBar.showSuccess(context, response.message);
                      locationController.clear();
                      context.pop();
                    },
                    error: (message) {
                      CustomSnackBar.showError(context, message);
                    },
                    orElse: () {},
                  );
                },
                child: BlocBuilder<AddLocationCubit, AddLocationState>(
                  builder: (context, state) {
                    final isLoading = state.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    );

                    return Column(
                      children: [
                        const CustomAppBar(label: 'Add Locations'),
                        SizedBox(height: 24.h),
                        AppTextField(
                          controller: locationController,
                          label: 'Location Name',
                          hint: 'Enter location name',
                        ),
                        SizedBox(height: 32.h),
                        CustomButton(
                          isLoading: isLoading,
                          onPressed: isLoading
                              ? null
                              : () {
                                  _handleSubmit(locationController.text);
                                },
                          child: Text(
                            'Submit',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
