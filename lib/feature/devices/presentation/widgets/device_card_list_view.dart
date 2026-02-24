import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_images.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../core/utils/enums.dart';
import '../../../home/presentation/screens/widgets/device_card.dart';
import '../../logic/device_cubit/device_cubit.dart';
import '../../logic/device_cubit/device_state.dart';
import 'edit_options_bottom_sheet.dart';

class DeviceCardListView extends StatelessWidget {
  const DeviceCardListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if (state.getDevicesState == RequestState.loading) {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 16.h,
              childAspectRatio: 0.75,
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24.r),
                      color: AppColors.kColor,
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .shimmer(duration: 1400.ms, curve: Curves.easeInOut);
            },
          );
        } else if (state.getDevicesState == RequestState.success) {
          if (state.devices.isEmpty) {
            return Column(
              children: [
                const Gap(20),
                Image.asset(AppImages.noFound, width: 200),
                Gap(20.h),
                Text(
                  'No device connect',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ],
            );
          }
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 16.h,
              childAspectRatio: 0.75,
            ),
            itemCount: state.devices.length,
            itemBuilder: (context, index) {
              final device = state.devices[index];
              return DeviceCard(
                    onLongPress: () {
                      final currentCubit = context.read<DeviceCubit>();
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => BlocProvider.value(
                          value: currentCubit,
                          child: EditOptionsBottomSheet(
                            deviceName: device.name,
                            deviceId: device.id,
                          ),
                        ),
                      );
                    },
                    onTap: () {
                      context.push(AppRouter.kDeviceDetails, extra: device.id);
                    },
                    title: device.name,
                    consumption: "17 Kh",
                    location: device.location,
                    leftIcon: AppIcons.tvNews,
                    rightIcon: AppIcons.bluetooth,
                    isOn: device.status == 'on',
                  )
                  .animate()
                  .fade(duration: 300.ms, delay: (index * 100).ms)
                  .slideY(
                    begin: 0.2,
                    end: 0,
                    curve: Curves.easeOut,
                    delay: (index * 100).ms,
                  )
                  .scale(
                    begin: const Offset(.95, .95),
                    duration: 300.ms,
                    delay: (index * 100).ms,
                  );
            },
          );
        } else {
          return Center(child: Text(state.errorMessageDevices ?? ''));
        }
        // return state.maybeWhen(
        //   getDevicesLoading: () => GridView.builder(
        //     shrinkWrap: true,
        //     physics: const NeverScrollableScrollPhysics(),
        //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //       crossAxisCount: 2,
        //       crossAxisSpacing: 16.w,
        //       mainAxisSpacing: 16.h,
        //       childAspectRatio: 0.75,
        //     ),
        //     itemCount: 4,
        //     itemBuilder: (context, index) {
        //       return Container(
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(24.r),
        //           color: AppColors.kColor,
        //         ),
        //       )
        //           .animate(onPlay: (controller) => controller.repeat())
        //           .shimmer(duration: 1400.ms, curve: Curves.easeInOut);
        //     },
        //   ),
        //   getDevicesSuccess: (devices, selectedCardIndex, showLocation) {
        //     if (devices.isEmpty) {
        //       return Column(
        //         children: [
        //           const Gap(20),
        //           Image.asset(AppImages.noFound, width: 200),
        //           Gap(20.h),
        //           Text(
        //             'No device connect',
        //             style: Theme.of(context).textTheme.headlineLarge,
        //           ),
        //         ],
        //       );
        //     }
        //     return GridView.builder(
        //       shrinkWrap: true,
        //       physics: const NeverScrollableScrollPhysics(),
        //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //         crossAxisCount: 2,
        //         crossAxisSpacing: 16.w,
        //         mainAxisSpacing: 16.h,
        //         childAspectRatio: 0.75,
        //       ),
        //       itemCount: devices.length,
        //       itemBuilder: (context, index) {
        //         final device = devices[index];
        //         return DeviceCard(
        //           onLongPress: () {},
        //           onTap: () {
        //             context.push(AppRouter.kDeviceDetails, extra: device);
        //           },
        //           title: device.name,
        //           consumption: "17 Kh",
        //           location: device.location,
        //           leftIcon: AppIcons.tvNews,
        //           rightIcon: AppIcons.bluetooth,
        //           isOn: device.status == 'on',
        //         )
        //             .animate()
        //             .fade(duration: 300.ms, delay: (index * 100).ms)
        //             .slideY(
        //           begin: 0.2,
        //           end: 0,
        //           curve: Curves.easeOut,
        //           delay: (index * 100).ms,
        //         )
        //             .scale(
        //           begin: const Offset(.95, .95),
        //           duration: 300.ms,
        //           delay: (index * 100).ms,
        //         );
        //       },
        //     );
        //   },
        //   error: (message) => Center(child: Text(message)),
        //   orElse: () => const SizedBox.shrink(),
        // );
      },
    );
  }
}

// import 'package:ecoshid/core/constants/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
// import '../../../../../core/constants/app_icons.dart';
// import '../../../../../core/constants/app_images.dart';
// import '../../../../../core/routing/app_router.dart';
// import '../../../home/presentation/screens/widgets/device_card.dart';
// import '../../logic/device_cubit/device_cubit.dart';
// import '../../logic/device_cubit/device_state.dart';
//
//
// class DeviceCardListView extends StatelessWidget {
//   const DeviceCardListView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<DeviceCubit, DeviceState>(
//       builder: (context, state) {
//         return state.maybeWhen(
//           getDevicesLoading: () => GridView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               crossAxisSpacing: 16.w,
//               mainAxisSpacing: 16.h,
//               childAspectRatio: 0.75,
//             ),
//             itemCount: 4,
//             itemBuilder: (context, index) {
//               return Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(24.r),
//                       color: AppColors.kColor,
//                     ),
//                   )
//                   .animate(onPlay: (controller) => controller.repeat())
//                   .shimmer(duration: 1400.ms, curve: Curves.easeInOut);
//             },
//           ),
//           getDevicesSuccess: (devices, selectedCardIndex, showLocation) {
//             if (devices.isEmpty) {
//               return Column(
//                 children: [
//                   const Gap(20),
//                   Image.asset(AppImages.noFound,width: 200,),
//                   Gap(20.h),
//                   Text(
//                     'No device connect',
//                     style: Theme.of(context).textTheme.headlineLarge,
//                   ),
//                 ],
//               );
//             }
//             return GridView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16.w,
//                 mainAxisSpacing: 16.h,
//                 childAspectRatio: 0.75,
//               ),
//               itemCount: devices.length, // بدل 4
//               itemBuilder: (context, index) {
//                 final device = devices[index];
//                 return DeviceCard(
//                   onLongPress: (){
//
//                   },
//                       onTap: () {
//                         context.push(AppRouter.kDeviceDetails, extra: device);
//                       },
//                       title: device.name,
//                       consumption: "17 Kh",
//                       location: device.location,
//                       leftIcon: AppIcons.tvNews,
//                       rightIcon: AppIcons.bluetooth,
//                       isOn: device.status == 'on',
//                     )
//                     .animate()
//                     .fade(duration: 300.ms, delay: (index * 100).ms)
//                     .slideY(
//                       begin: 0.2,
//                       end: 0,
//                       curve: Curves.easeOut,
//                       delay: (index * 100).ms,
//                     )
//                     .scale(
//                       begin: const Offset(.95, .95),
//                       duration: 300.ms,
//                       delay: (index * 100).ms,
//                     );
//               },
//             );
//           },
//           error: (message) => Center(child: Text(message)),
//           orElse: () => const SizedBox.shrink(),
//         );
//       },
//     );
//   }
// }
