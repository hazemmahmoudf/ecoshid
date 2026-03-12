import 'package:ecoshid/feature/admin/presentation/widgets/no_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../logic/locations_cubit/locations_cubit.dart';
import '../../logic/delete_location_cubit/delete_location_cubit.dart';
import 'admin_appbar.dart';
import 'card_options_sheet.dart';
import 'card_widget.dart';

class LocationsBody extends StatefulWidget {
  const LocationsBody({super.key});

  @override
  State<LocationsBody> createState() => _LocationsBodyState();
}

class _LocationsBodyState extends State<LocationsBody> {
  late bool _wasRouteCurrent;

  @override
  void initState() {
    super.initState();
    _wasRouteCurrent = false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final routeIsCurrent = ModalRoute.of(context)?.isCurrent ?? false;

    if (routeIsCurrent && !_wasRouteCurrent) {
      final state = context.read<LocationsCubit>().state;
      final isLoading = state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      );
      if (!isLoading) {
        context.read<LocationsCubit>().fetchLocations();
      }
    }

    _wasRouteCurrent = routeIsCurrent;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(top: 40.h, left: 16.w, right: 16.w),
              child: Column(
                children: [
                  AdminAppbar(
                    text: 'Locations',
                    onTap: () {
                      context.push(AppRouter.kAddLocations);
                    },
                  ),
                  SizedBox(height: 40.h),
                  BlocListener<DeleteLocationCubit, DeleteLocationState>(
                    listener: (context, state) {
                      state.maybeWhen(
                        success: (response) {
                          CustomSnackbar.showSuccess(
                            context,
                            response.message ?? 'Location deleted successfully',
                          );
                          context.read<LocationsCubit>().fetchLocations();
                        },
                        error: (message) {
                          CustomSnackbar.showError(context, message);
                        },
                        orElse: () {},
                      );
                    },
                    child: BlocBuilder<LocationsCubit, LocationsState>(
                      builder: (context, state) {
                        return state.maybeWhen(
                          loading: () => _buildLoadingState(),
                          success: (locations) {
                            if (locations.isEmpty) {
                              return const NoWidget(
                                text: 'No locations available yet',
                                secondryText: 'location',
                              );
                            }
                            return Column(
                              children: List.generate(locations.length, (
                                index,
                              ) {
                                final location = locations[index];
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 20.h),
                                  child: CardWidget(
                                    title: location.name,
                                    icon: AppIcons.location,
                                    onTap: () {
                                      CardOptionsSheet.show(
                                        context,
                                        title: location.name,
                                        iconPath: AppIcons.location,
                                        onEdit: () {
                                          context.pop();
                                          context.push(
                                            AppRouter.kEditLocations,
                                            extra: location.id,
                                          );
                                        },
                                        onDelete: () {
                                          showConfirmDialog(
                                            context: context,
                                            title:
                                                'Are you sure you want to delete this location ?',
                                            cancelText: 'Cancel',
                                            confirmText: 'Confirm',
                                            confirmButtonColor:
                                                AppColors.errorColor,
                                            titleAlign: TextAlign.center,
                                            onCancel: () => context.pop(),
                                            onConfirm: () {
                                              context
                                                  .read<DeleteLocationCubit>()
                                                  .deleteLocation(location.id);
                                              context.pop(); // close dialog
                                              context.pop(); // close sheet
                                            },
                                          );
                                        },
                                      );
                                    },
                                  ),
                                );
                              }),
                            );
                          },
                          error: (message) => _buildErrorState(message),
                          orElse: () => const SizedBox.shrink(),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: 50.h),
        child: const CircularProgressIndicator(color: AppColors.primaryColor),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: 50.h),
        child: Column(
          children: [
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.h),
            ElevatedButton(
              onPressed: () {
                context.read<LocationsCubit>().fetchLocations();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
