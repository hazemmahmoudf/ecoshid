import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/utils/enums.dart';
import '../../logic/device_cubit/device_cubit.dart';
import '../../logic/device_cubit/device_state.dart';
import 'card_item_list_view.dart';
import 'device_card_list_view.dart';
import 'pill_selector_widget.dart';

class AllDevicesBody extends StatefulWidget {
  const AllDevicesBody({super.key});

  @override
  State<AllDevicesBody> createState() => _AllDevicesBodyState();
}

class _AllDevicesBodyState extends State<AllDevicesBody>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return CustomMaterialIndicator(
      onRefresh: () async {
        final deviceCubit = context.read<DeviceCubit>();
        if (mounted) {
          await deviceCubit.getDevices();
        }
      },
      indicatorBuilder: (context, controller) {
        return AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            return Container(
              width: 200,
              height: 200,
              decoration: const BoxDecoration(
                color: AppColors.backGroundColor,
                shape: BoxShape.circle,
              ),
              child: Transform.rotate(
                angle: controller.value * 6.3,
                child: child,
              ),
            );
          },
          child: Image.asset(AppImages.logo),
        );
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            const CustomAppBar(label: 'Devices', showBackIcon: false),
            SizedBox(height: 40.h),
            const PillSelectorWidget(),
            SizedBox(height: 24.h),
            const CardItemListView(),
            const DeviceCardListView(),
            SizedBox(height: 24.h),
            CustomButton(
              onPressed: () {
                context.push(AppRouter.kAddNewDevice);
              },
              child: Text(
                'Add New Device',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
