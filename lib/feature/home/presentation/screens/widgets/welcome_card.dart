import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_images.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/icon_widget.dart';
import '../../../../profile/logic/profile_cubit/profile_cubit.dart';
import '../../../../profile/logic/profile_cubit/profile_state.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              children: [
               Icon(Icons.person, size: 45, color: AppColors.labelsColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          'Welcome',
                          style: Theme.of(context).textTheme.bodySmall
                      ),
                      SizedBox(height: 2),
                      BlocBuilder<ProfileCubit, ProfileState>(
                        builder: (context, state) {
                          final String? name = state.maybeWhen(
                            success: (data) => data.data?.name,
                            orElse: () => null,
                          );
            
                          final bool isLoading = state.maybeWhen(
                            loading: () => true,
                            initial: ()=>true,
                            orElse: () => false,
                          );
            
                          return Skeletonizer(
                            enabled: isLoading,
                            child: Text(
                              name ?? 'User        ',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.primaryTextColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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
        ),

        IconWidget(
          isDevice: false,
          icon: AppIcons.notification,
          borderRadius: 12,
          width: 28,
          height: 28,
          onTap: () {
            context.push(AppRouter.kNotification);
            HapticFeedback.heavyImpact();
          },
        ),
      ],
    );
  }
}