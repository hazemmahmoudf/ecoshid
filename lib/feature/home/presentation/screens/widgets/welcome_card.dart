import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_images.dart';
 import '../../../../../core/widgets/icon_widget.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage(AppImages.person),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome', style: Theme.of(context).textTheme.bodySmall),
                SizedBox(height: 4),
                Text(
                  'Mohamed Ali',
                  style: Theme.of(context).textTheme.headlineSmall,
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
          onTap: (){
            context.pushNamed(AppRoutes.notification);
          },
        ),
      ],
    );
  }
}
