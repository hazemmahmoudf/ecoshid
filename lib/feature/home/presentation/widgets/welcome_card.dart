import 'package:ecoshid/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/widgets/icon_widget.dart';
import '../../../profile/logic/profile_cubit/profile_cubit.dart';
import '../../../profile/logic/profile_cubit/profile_state.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Icon(Icons.person, size: 40.r, color: AppColors.labelsColor),
               SizedBox(width: 12.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Welcome',
                      style: Theme.of(context).textTheme.bodySmall
                    ),

                    const SizedBox(height: 2),

                    // NAME (MAIN TEXT)
                    // NAME (MAIN TEXT)
                    BlocBuilder<ProfileCubit, ProfileState>(
                      builder: (context, state) {
                        final String? name = state.maybeWhen(success: (data) => data.data?.name, orElse: () => null);

                        final bool isLoading = state.maybeWhen(
                          loading: () => true,
                          initial: () => true,
                          orElse: () => false,
                        );

                        return Skeletonizer(
                          enabled: isLoading,
                          child: Text(
                            name ?? 'User',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 13.sp
                              )
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        IconWidget(
          isDevice: false,
          icon: AppIcons.notification,
          borderRadius: 12.r,
          width: 22,
          height: 22,
          onTap: () {
            context.push(Routes.notifications);
            HapticFeedback.mediumImpact();
          },
        ),
      ],
    );
  }
}


