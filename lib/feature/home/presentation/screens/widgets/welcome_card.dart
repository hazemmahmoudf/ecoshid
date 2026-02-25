import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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
        Row(
          children: [
            const CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage(AppImages.person),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                  'Welcome',
                  style: Theme.of(context).textTheme.bodySmall,
                  minFontSize: 12,
                  maxFontSize: 16,
                ),
                const SizedBox(height: 4),
                BlocSelector<ProfileCubit, ProfileState, String?>(
                  selector: (state) {
                    return state.maybeWhen(
                      success: (data) => data.data?.name,
                      orElse: () => null,
                    );
                  },
                  builder: (context, name) {
                    return AutoSizeText(
                      name ?? 'User',
                      style: Theme.of(context).textTheme.headlineSmall,
                      minFontSize: 14,
                      maxFontSize: 20,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    );
                  },
                ),
              ],
            ),
          ],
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
