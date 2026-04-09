import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_snackbar.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../logic/badges_cubit/badges_cubit.dart';
import '../../logic/delete_badge_cubit/delete_badge_cubit.dart';
import 'admin_appbar.dart';
import 'card_options_sheet.dart';
import 'card_widget.dart';
import 'no_widget.dart';

class BadgesBody extends StatefulWidget {
  const BadgesBody({super.key});

  @override
  State<BadgesBody> createState() => _BadgesBodyState();
}

class _BadgesBodyState extends State<BadgesBody> {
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
      final state = context.read<BadgesCubit>().state;
      final isLoading = state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      );
      if (!isLoading) {
        context.read<BadgesCubit>().fetchBadges();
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
                    text: 'Badges',
                    onTap: () {
                      context.push(AppRouter.kAddBadges);
                    },
                  ),
                  SizedBox(height: 40.h),
                  BlocListener<DeleteBadgeCubit, DeleteBadgeState>(
                    listener: (context, state) {
                      state.maybeWhen(
                        success: (response) {
                          CustomSnackBar.showSuccess(
                            context,
                            response.message ?? 'Badge deleted successfully',
                          );
                          context.read<BadgesCubit>().fetchBadges();
                        },
                        error: (message) {

                          CustomSnackBar.showError(context, message);
                        },
                        orElse: () {},
                      );
                    },
                    child: BlocBuilder<BadgesCubit, BadgesState>(
                      builder: (context, state) {
                        return state.maybeWhen(
                          loading: () => _buildLoadingState(),
                          success: (badges) {
                            if (badges.isEmpty) {
                              return const NoWidget(text: 'No badges available yet', secondryText: 'badge');
                            }
                            return Column(
                              children: List.generate(
                                badges.length,
                                (index) {
                                  final badge = badges[index];
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 20.h),
                                    child: CardWidget(
                                      isBadge: true,
                                      title: badge.name,
                                      icon: badge.badgeIcon,
                                      description: badge.description,
                                      onTap: () {
                                        CardOptionsSheet.show(
                                          context,
                                          title: badge.name,
                                          iconPath: badge.badgeIcon,
                                          onEdit: () {
                                            context.pop();
                                       context.push('${AppRouter.kEditBadges}/${badge.id}');

                                          },
                                          onDelete: () {
                                            showConfirmDialog(
                                              context: context,
                                              title:
                                                  'Are you sure you want to delete this badge ?',
                                              cancelText: 'Cancel',
                                              confirmText: 'Confirm',
                                              confirmButtonColor:
                                                  AppColors.errorColor,
                                              titleAlign: TextAlign.center,
                                              onCancel: () => context.pop(),
                                              onConfirm: () {
                                                context
                                                    .read<DeleteBadgeCubit>()
                                                    .deleteBadge(badge.id);
                                                context.pop(); // close dialog
                                                context.pop(); // close sheet
                                              },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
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
        child: const CircularProgressIndicator(
          color: AppColors.primaryColor,
        ),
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
                context.read<BadgesCubit>().fetchBadges();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
