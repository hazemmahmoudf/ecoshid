import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:ecoshid/feature/all_devices/presentation/screens/widgets/custom_app_bar.dart';
import 'package:ecoshid/feature/home/presentation/screens/widgets/custom_buttom.dart';
import 'package:ecoshid/feature/home/presentation/screens/widgets/icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import 'card_details.dart';
import 'usage_summary.dart';

class DeviceDetailsBody extends StatelessWidget {
  const DeviceDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Smart Light'),
        SizedBox(height: 32.h),
        CardDetails(),
        SizedBox(height: 24.h),
        UsageSummary(),
        TipsWidget(),
       // SizedBox(height: 24.h,),
        CustomButton(onPressed: (){}, child: SvgPicture.asset(AppIcons.off2),borderRadius: 24,),
        SizedBox(height: 40.h,),
      ],
    );
  }
}

class TipsWidget extends StatelessWidget {
  const TipsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 18.h),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      decoration: kBoxDecoration(
        hasBoxShadow: false,
        backgroundColor: AppColors.bgCardColor,
      ),
      child: Row(
        children: [
          IconWidget(
            bgColor: AppColors.secondaryColorLight,
            icon: AppIcons.lamp,
            borderRadius: 50,
            width: 25,
            height: 25,
            isDevice: false,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              'Tip: Turning off unused devices can help reduce your total energy cost.',
              style: AppTheme.darkTheme.textTheme.headlineSmall,
              //overflow: TextOverflow.ellipsis,
              //maxLines: 2,
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
