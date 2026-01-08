import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/utils/navigator_extentions.dart';
import 'device_card.dart';

class DeviceCardListView extends StatelessWidget {
  const DeviceCardListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return   GridView.builder(
        shrinkWrap: true,
        physics:
        const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عمودين
          crossAxisSpacing: 16.w, // مسافة أفقية بين الأعمدة
          mainAxisSpacing: 16.h, // مسافة عمودية بين الصفوف
          childAspectRatio: 0.75,

        ),
        itemCount: 4,
        itemBuilder: (context, index) {
          return DeviceCard(
            onTap: () {
              context.pushNamed(
                AppRoutes.deviceDetails,
              );
            },
            title: 'Smart Light',
            consumption: '15 kWh',
            location: 'Living Room',
            leftIcon: AppIcons.tvNews,
            rightIcon: AppIcons.bluetooth,
            isOn: index % 2 == 0, // تشغيل وإيقاف بالتناوب للأمثلة
          );
        },
      );
  }
}
