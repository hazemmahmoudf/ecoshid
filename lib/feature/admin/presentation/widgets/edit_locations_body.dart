import 'package:ecoshid/core/widgets/app_Text_field.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../data/models/location_data.dart';
import '../../logic/update_location_cubit/update_location_cubit.dart';

class EditLocationsBody extends StatefulWidget {
  final String locationId;
  final LocationData location;

  const EditLocationsBody({
    super.key,
    required this.locationId,
    required this.location,
  });

  @override
  State<EditLocationsBody> createState() => _EditLocationsBodyState();
}

class _EditLocationsBodyState extends State<EditLocationsBody> {
  late final TextEditingController locationController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    locationController = TextEditingController(
      text: widget.location.name,
    );
  }

  void _handleUpdate() {
    if (_formKey.currentState!.validate()) {
      context.read<UpdateLocationCubit>().updateLocation(
        id: widget.locationId,
        name: locationController.text.trim(),
      );
    }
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
              padding: EdgeInsets.only(
                left: 16.w,
                right: 16.w,
                top: 10.h,
              ),
              child: BlocListener<UpdateLocationCubit, UpdateLocationState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (response) {
                      CustomSnackBar.showSuccess(
                        context,
                        response.message,
                      );
                      context.pop();
                    },
                    error: (message) {
                      CustomSnackBar.showError(
                        context,
                        message,
                      );
                    },
                    orElse: () {},
                  );
                },
                child: _buildContent(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return BlocBuilder<UpdateLocationCubit, UpdateLocationState>(
      builder: (context, updateState) {
        final isLoading = updateState.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return Form(
          key: _formKey,
          child: Column(
            children: [
              const CustomAppBar(
                label: 'Edit Location',
              ),

              SizedBox(height: 50.h),

              AppTextField(
                controller: locationController,
                label: 'Location Name',
                hint: 'Enter location name',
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

              SizedBox(height: 40.h),
            ],
          ),
        );
      },
    );
  }
}