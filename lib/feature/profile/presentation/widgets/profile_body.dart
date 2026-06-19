// ignore_for_file: deprecated_member_use, use_build_context_synchronously, curly_braces_in_flow_control_structures, non_constant_identifier_names, strict_top_level_inference

import 'package:ecoshid/core/widgets/custom_loader.dart';
import 'package:ecoshid/feature/profile/presentation/widgets/user_badges_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../../core/widgets/custom_app_bar.dart';
import '../../../../../core/widgets/custom_snackbar.dart';
import '../../../../../core/widgets/show_confirm_dialog.dart';
import '../../../../core/helper/functions/notification_permission.dart';
import '../../../../core/routing/routes.dart';
import '../../../auth/logic/login_cubit/auth_cubit.dart';
import '../../../auth/logic/login_cubit/auth_state.dart';
import '../../data/model/badge_model.dart';
import '../../data/model/tile_row_model.dart';
import '../../data/model/user_model.dart';
import '../../logic/profile_cubit/profile_cubit.dart';
import '../../logic/profile_cubit/profile_state.dart';
import 'help_center_card.dart';
import 'settings_section.dart';

class ProfileBody extends StatefulWidget {
  const ProfileBody({super.key});

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  get CustomSnackbar => null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final profileCubit = context.read<ProfileCubit>();
        profileCubit.loadProfileFromCache();
        profileCubit.fetchAndCacheProfile();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.only(bottom: 40.h),
            child: Column(
              children: [
                const CustomAppBar(label: 'Settings & Profile', showBackIcon: false),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Hello ',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.copyWith(color: AppColors.primaryTextColor.withOpacity(0.8)),
                    ),
                    BlocSelector<ProfileCubit, ProfileState, String?>(
                      selector: (state) {
                        return state.maybeWhen(success: (data) => data.data?.username, orElse: () => null);
                      },
                      builder: (context, username) {
                        return Text(
                          username != null ? '@$username' : 'UserName',
                          style: Theme.of(
                            context,
                          ).textTheme.headlineMedium!.copyWith(color: Colors.white, fontWeight: FontWeight.bold,
                          fontSize: 16.sp,)
                        );
                      },
                    ),
                  ],
                ),
                Gap(20),
                BlocSelector<ProfileCubit, ProfileState, List<BadgeModel>?>(
                  selector: (state) {
                    return state.maybeWhen(success: (data) => data.data?.badges, orElse: () => []);
                  },
                  builder: (context, badges) {
                    return UserBadgesSection(badges: badges ?? []);
                  },
                ),
                SizedBox(height: 18.h),
                BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    final notificationEnabled = state.maybeWhen(
                  success: (data) => data.data?.notificationEnabled ?? false,
                  orElse: () => false,
                );
                    return SettingsSection(
                      items: [
                        TileRowModel(
                          label: 'Edit profile',
                          iconRight: AppIcons.edit,
                          actionType: TileActionType.navigation,
                          onTap: () async {
                            final result = await context.push<UserModel>(Routes.editProfile);
                            if (result != null) {
                              final profileCubit = context.read<ProfileCubit>();
                              profileCubit.updateUsername(result.username ?? '');
                              profileCubit.updateName(result.name ?? '');
                            }
                          },
                        ),
                        TileRowModel(
                          label: 'Change password',
                          iconRight: AppIcons.password2,
                          actionType: TileActionType.navigation,
                          onTap: () {
                            context.push(Routes.changePassword);
                          },
                        ),
                        TileRowModel(
                          isLogOut: true,
                          label: 'Delete account',
                          iconRight: AppIcons.trash,
                          actionType: TileActionType.dialog,
                          onTap: () {
                            showConfirmDialog(
                              context: context,
                              title: 'Are you sure you want to delete your account?',
                              cancelText: 'Cancel',
                              confirmText: 'Confirm',
                              onCancel: () => context.pop(),
                              onConfirm: () async {
                                context.pop();
                                CustomLoader.show(context,);

                                final authCubit = context.read<AuthCubit>();
                                final result = await authCubit.deleteUser();

                                CustomLoader.dismiss();

                                result.when(
                                  success: (_) async {
                                    if (!context.mounted) return;
                                    context.go(Routes.login

                                        , extra: {'resetDone': true});
                                    CustomSnackBar.showSuccess(context, "Account deleted successfully");
                                  },
                                  failure: (error) {
                                    CustomSnackBar.showError(
                                      context,
                                      error.apiErrorModel.message ?? "Failed to delete account",
                                    );
                                  },
                                );
                              },
                              confirmButtonColor: AppColors.errorColor,
                              titleAlign: TextAlign.center,
                            );
                          },
                        ),
                        TileRowModel(
                          label: 'Notifications',
                          iconRight: AppIcons.notification,
                          isToggle: true,
                          toggleValue: notificationEnabled,
                          actionType: TileActionType.toggle,
   onToggle: (value) async {
                        final profileCubit = context.read<ProfileCubit>();
                        final isEnabling = !notificationEnabled;

                        // If user is trying to ENABLE notifications, check/request permission
                        if (isEnabling) {
                          // Check current permission status
                          var permissionStatus =
                              await NotificationPermissionHelper.checkPermissionStatus();

                          // If not granted, request permission
                          if (permissionStatus !=
                              NotificationPermissionStatus.granted) {
                            permissionStatus =
                                await NotificationPermissionHelper.requestPermission();

                            // If still not granted after request, show settings dialog
                            if (permissionStatus !=
                                NotificationPermissionStatus.granted) {
                              if (!context.mounted) return;

                              // Show snackbar indicating permission is required
                              CustomSnackbar.showError(
                                context,
                                'Notification permission is required',
                              );

                              // Show settings dialog
                              await NotificationPermissionHelper.showSettingsDialog(
                                context,
                              );

                              // Don't call the API or update state - just return
                              return;
                            }
                          }

                          // Permission granted, proceed with toggle
                          final result = await profileCubit.toggleNotifications(
                            isEnabling: true,
                            permissionStatus: permissionStatus,
                          );

                          if (!context.mounted) return;

                          result.when(
                            success: (message) {
                              CustomSnackbar.showSuccess(context, message);
                            },
                            failure: (error) {
                              CustomSnackbar.showError(
                                context,
                                error.apiErrorModel.message ??
                                    'Failed to toggle notifications',
                              );
                            },
                          );
                        } else {
                          // User is DISABLING notifications, no permission check needed
                          final result = await profileCubit.toggleNotifications(
                            isEnabling: false,
                            permissionStatus:
                                NotificationPermissionStatus.granted,
                          );

                          if (!context.mounted) return;

                          result.when(
                            success: (message) {
                              CustomSnackbar.showSuccess(context, message);
                            },
                            failure: (error) {
                              CustomSnackbar.showError(
                                context,
                                error.apiErrorModel.message ??
                                    'Failed to toggle notifications',
                              );
                            },
                          );
                        }
                      },
                                           ),
                        TileRowModel(
                          label: 'Privacy Policy',
                          iconRight: AppIcons.privacy3,
                          actionType: TileActionType.navigation,
                          onTap: () {
                            GoRouter.of(context).push(Routes.privacyPolicy);
                          },
                        ),
                        const TileRowModel(
                          label: 'Help Center',
                          iconRight: AppIcons.help,
                          iconLeft: AppIcons.arrowRigthWhite,
                          actionType: TileActionType.expand,
                          expandContent: [HelpCenterCard(phone: '+20 120 274 8526', email: 'ssportify81@gmail.com')],
                        ),
                        TileRowModel(
                          isLogOut: true,
                          label: 'Logout',
                          iconRight: AppIcons.logout2,
                          actionType: TileActionType.dialog,
                          onTap: () {
                            showConfirmDialog(
                              context: context,
                              title: 'Are you sure you want to\n log out?',
                              cancelText: 'Cancel',
                              confirmText: 'Confirm',
                              onCancel: () => context.pop(),
                              onConfirm: () async {
                                context.pop();
                                CustomLoader.show(context);

                                final authCubit = context.read<AuthCubit>();
                                final result = await authCubit.logout();

                                CustomLoader.dismiss();

                                result.when(
                                  success: (_) async {
                                    if (!context.mounted) return;
                                    context.go(Routes.login, extra: {'resetDone': true});
                                    CustomSnackBar.showSuccess(context, "Logout successful");
                                  },
                                  failure: (error) {
                                    CustomSnackBar.showError(
                                      context,
                                      error.apiErrorModel.message ?? "Failed to log out",
                                    );
                                  },
                                );
                              },
                              confirmButtonColor: AppColors.errorColor,
                              titleAlign: TextAlign.center,
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
