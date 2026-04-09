import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../logic/get_location_cubit/get_location_cubit.dart';
import '../../logic/update_location_cubit/update_location_cubit.dart';

class EditLocationsBody extends StatefulWidget {
  final String locationId;

  const EditLocationsBody({
    super.key,
    required this.locationId,
  });

  @override
  State<EditLocationsBody> createState() => _EditLocationsBodyState();
}

class _EditLocationsBodyState extends State<EditLocationsBody> {
  final TextEditingController locationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<GetLocationCubit>().getLocation(widget.locationId);
  }

  void _handleUpdate() {
    if (locationController.text.isEmpty) {

      CustomSnackBar.showError(context, 'Please enter location name');
      return;
    }

    context.read<UpdateLocationCubit>().updateLocation(
          id: widget.locationId,
          name: locationController.text,
        );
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
              child: BlocListener<UpdateLocationCubit, UpdateLocationState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (response) {
                      CustomSnackBar.showSuccess(context, response.message);
                      context.pop();
                    },
                    error: (message) {
                      CustomSnackBar.showError(context, message);
                    },
                    orElse: () {},
                  );
                },
                child: BlocBuilder<GetLocationCubit, GetLocationState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      loading: () => _buildLoadingState(),
                      success: (location) {
                        // Pre-fill the name field if empty
                        if (locationController.text.isEmpty && mounted) {
                          locationController.text = location.name;
                        }

                        return _buildContent(context);
                      },
                      error: (message) => _buildErrorState(message),
                      orElse: () => const SizedBox.shrink(),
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

  Widget _buildLoadingState() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 25.h),
        child: Column(
          children: [
            const CustomAppBar(label: 'Edit Location'),
            SizedBox(height: 60.h),
            const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Column(
      children: [
        const CustomAppBar(label: 'Edit Location'),
        SizedBox(height: 60.h),
        Center(
          child: Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    return BlocBuilder<UpdateLocationCubit, UpdateLocationState>(
      builder: (context, updateState) {
        final isLoading = updateState.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return Column(
          children: [
            const CustomAppBar(label: 'Edit Location'),
            SizedBox(height: 24.h),
            AppTextField(
              controller: locationController,
              label: 'Location Name',
              hint: 'Enter location name',
              validator: Validators.title,
            ),
            SizedBox(height: 32.h),
            CustomButton(
              isLoading: isLoading,
              onPressed: isLoading ? null : _handleUpdate,
              child: Text(
                'Update',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          ],
        );
      },
    );
  }
}
