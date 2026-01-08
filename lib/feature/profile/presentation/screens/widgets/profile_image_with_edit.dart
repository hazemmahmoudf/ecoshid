import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_images.dart';

class ProfileImageWithEdit extends StatelessWidget {
  final double radius;
  const ProfileImageWithEdit({super.key,this.radius=65});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(radius: radius, backgroundImage: const AssetImage(AppImages.person)),
        Positioned(
          bottom: 4,
          right: 4,
          child: Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(AppIcons.edit, width: 18, height: 18),
            ),
          ),
        ),
      ],
    );
  }
}
