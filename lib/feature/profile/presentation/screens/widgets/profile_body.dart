// ignore_for_file: deprecated_member_use, use_build_context_synchronously, curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/app_snackbar.dart';
import '../../../../../core/widgets/custom_app_bar.dart';
import '../../../../../core/widgets/show_confirm_dialog.dart';
import '../../../../auth/logic/login_cubit/auth_cubit.dart';
import '../../../data/model/tile_row_model.dart';

import '../../../logic/profile_cubit/profile_cubit.dart';
import '../../../logic/profile_cubit/profile_state.dart';
import 'help_center_card.dart';
import 'settings_section.dart';

class ProfileBody extends StatefulWidget {
  const ProfileBody({super.key});

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  @override
  void initState() {
    super.initState();
    final profileCubit = context.read<ProfileCubit>();
    profileCubit.loadProfileFromCache();
    profileCubit.fetchAndCacheProfile();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.only(bottom: 40.h),
        child: Column(
          children: [
            const CustomAppBar(
              label: 'Settings & Profile',
              showBackIcon: false,
            ),
            SizedBox(height: 26.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Hello ',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: AppColors.primaryTextColor.withOpacity(0.8),
                  ),
                ),
                BlocSelector<ProfileCubit, ProfileState, String?>(
                  selector: (state) {
                    return state.maybeWhen(
                      success: (data) => data.data?.username,
                      orElse: () => null,
                    );
                  },
                  builder: (context, username) {
                    return Text(
                      username != null ? '@$username' : 'UserName',
                      style: Theme.of(context).textTheme.headlineMedium!
                          .copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 18.h),
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                return SettingsSection(
                  items: [
                    TileRowModel(
                      label: 'Edit profile',
                      iconRight: AppIcons.edit,
                      actionType: TileActionType.navigation,
                      onTap: () async {
                        final result = await context.push<Map<String, String>>(
                          AppRouter.kEditProfile,
                        );
                        if (result != null) {
                          final profileCubit = context.read<ProfileCubit>();
                          if (result['username'] != null) {
                            profileCubit.updateUsername(result['username']!);
                          }
                          if (result['name'] != null)
                            profileCubit.updateName(result['name']!);
                        }
                      },
                    ),
                    TileRowModel(
                      label: 'Change password',
                      iconRight: AppIcons.password2,
                      actionType: TileActionType.navigation,
                      onTap: () {
                        context.push(AppRouter.kChangePassword);
                      }, // Navigate to change password
                    ),
                    TileRowModel(
                      isLogOut: true,
                      label: 'Delete account',
                      iconRight: AppIcons.trash,
                      actionType: TileActionType.dialog,
                      onTap: () {
                        showConfirmDialog(
                          context: context,
                          title:
                              'Are you sure you want to delete your account?',
                          cancelText: 'Cancel',
                          confirmText: 'Delete',
                          onCancel: () => context.pop(),
                          onConfirm: () async {
                            context.pop();
                            final authCubit = context.read<AuthCubit>();
                            final result = await authCubit.deleteUser();
                            result.when(
                              success: (_) async {
                                if (!context.mounted) return;

                                context.go(
                                  AppRouter.kLogin,
                                  extra: {'resetDone': true},
                                );
                                AppSnackBar.show(
                                  context,
                                  message: 'Account deleted successfully.',
                                  backgroundColor: AppColors.errorColor,
                                );
                              },
                              failure: (error) {
                                AppSnackBar.show(
                                  context,
                                  message:
                                      error.apiErrorModel.message ??
                                      "Delete failed",
                                  backgroundColor: AppColors.errorColor
                                      .withOpacity(0.6),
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
                      actionType: TileActionType.toggle,
                      onToggle: (value) async {},
                    ),
                    TileRowModel(
                      label: 'Privacy Policy',
                      iconRight: AppIcons.privacy3,
                      actionType: TileActionType.navigation,
                      onTap: () {
                        GoRouter.of(context).push(AppRouter.kPrivacyPolicy);
                      }, // Navigate to privacy policy
                    ),
                    const TileRowModel(
                      label: 'Help Center',
                      iconRight: AppIcons.help,
                      iconLeft: AppIcons.arrowRigthWhite,
                      actionType: TileActionType.expand,
                      expandContent: [
                        HelpCenterCard(
                          phone: '+20 120 274 8526',
                          email: 'ssportify81@gmail.com',
                        ),
                      ],
                    ),
                    TileRowModel(
                      isLogOut: true,
                      label: 'Logout',
                      iconRight: AppIcons.logOut,
                      actionType: TileActionType.dialog,
                      onTap: () {
                        showConfirmDialog(
                          context: context,
                          title: 'Are you sure you want to log out?',
                          cancelText: 'Cancel',
                          confirmText: 'Logout',
                          onCancel: () => context.pop(),
                          onConfirm: () async {
                            context.pop();

                            final authCubit = context.read<AuthCubit>();
                            final result = await authCubit.logout();

                            result.when(
                              success: (_) async {
                                if (!context.mounted) return;
                                context.go(
                                  AppRouter.kLogin,
                                  extra: {'resetDone': true},
                                );
                                AppSnackBar.show(
                                  context,
                                  message: 'Logged out successfully.',
                                  backgroundColor: AppColors.errorColor
                                      .withOpacity(0.6),
                                  duration: const Duration(seconds: 2),
                                );
                              },
                              failure: (error) {
                                AppSnackBar.show(
                                  context,
                                  message:
                                      error.apiErrorModel.message ??
                                      "Logout failed",
                                  backgroundColor: AppColors.errorColor,
                                  duration: const Duration(seconds: 2),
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
  }
}
