import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/enums.dart';
import '../../logic/device_cubit/device_cubit.dart';
import '../../logic/device_cubit/device_state.dart';
import 'card_item.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CardItemListView extends StatelessWidget {
  const CardItemListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeviceCubit, DeviceState>(
      listener: (context, state) {
        if (state.createDeviceState == RequestState.success) {
          context.read<DeviceCubit>().getDevices();
        }
      },
      builder: (context, state) {
        final cubit = context.read<DeviceCubit>();
        if (state.showLocation) {
          final locations = state.allDevices
              .map((device) => device.location)
              .toSet()
              .toList();
          return SizedBox(
            height: 36.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: locations.length,
              separatorBuilder: (_, _) => SizedBox(width: 8.w),
              itemBuilder: (_, index) {
                return CardItem(
                  label: locations[index],
                  selected: state.selectedCardIndex == index,
                  onTap: () => cubit.onCardSelected(index, locations[index]),
                );
              },
            ),
          );
        } else {
          return SizedBox(
            height: 36.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.categories.length,
              separatorBuilder: (_, _) => SizedBox(width: 8.w),
              itemBuilder: (_, index) {
                return CardItem(
                  label: state.categories[index].name,
                  selected: state.selectedCardIndex == index,
                  onTap: () =>
                      cubit.onCardSelected(index, state.categories[index].id),
                );
              },
            ),
          );
        }
        // return state.maybeWhen(
        //   /// ================= Loading Categories =================
        //   getCategoriesLoading: () => SizedBox(
        //     height: 36.h,
        //     child: ListView.separated(
        //       scrollDirection: Axis.horizontal,
        //       itemCount: 5,
        //       separatorBuilder: (_, _) => SizedBox(width: 8.w),
        //       itemBuilder: (_, index) {
        //         return Container(
        //           width: 90.w,
        //           height: 36.h,
        //           decoration: BoxDecoration(
        //             borderRadius: BorderRadius.circular(20.r),
        //             gradient: const LinearGradient(
        //               colors: [
        //                 AppColors.labelsColor,
        //                 AppColors.primaryColor,
        //               ],
        //             ),
        //           ),
        //         )
        //             .animate(onPlay: (controller) => controller.repeat())
        //             .shimmer(duration: 300.ms);
        //       },
        //     ),
        //   ),
        //
        //   /// ================= Categories Success =================
        //   getCategoriesSuccess: (categories, selectedCardIndex, showLocation, _, _) {
        //     return SizedBox(
        //       height: 36.h,
        //       child: ListView.separated(
        //         scrollDirection: Axis.horizontal,
        //         itemCount: categories.length,
        //         separatorBuilder: (_, _) => SizedBox(width: 8.w),
        //         itemBuilder: (_, index) {
        //           return CardItem(
        //             label: categories[index].name,
        //             selected: selectedCardIndex == index,
        //             onTap: () =>
        //                 cubit.onCardSelected(index, categories[index].id),
        //           );
        //         },
        //       ),
        //     );
        //   },
        //
        //   /// ================= Devices Success =================
        //   getDevicesSuccess: (devices, selectedCardIndex, showLocation) {
        //     if (showLocation) {
        //       final locations = cubit.allDevices
        //           .map((device) => device.location.trim())
        //           .toSet()
        //           .toList();
        //
        //       return SizedBox(
        //         height: 36.h,
        //         child: ListView.separated(
        //           scrollDirection: Axis.horizontal,
        //           itemCount: locations.length,
        //           separatorBuilder: (_, _) => SizedBox(width: 8.w),
        //           itemBuilder: (_, index) {
        //             return CardItem(
        //               label: locations[index],
        //               selected: selectedCardIndex == index,
        //               onTap: () =>
        //                   cubit.onCardSelected(index, locations[index]),
        //             );
        //           },
        //         ),
        //       );
        //     } else {
        //       final categories = cubit.allCategories;
        //
        //       return SizedBox(
        //         height: 36.h,
        //         child: ListView.separated(
        //           scrollDirection: Axis.horizontal,
        //           itemCount: categories.length,
        //           separatorBuilder: (_, _) => SizedBox(width: 8.w),
        //           itemBuilder: (_, index) {
        //             return CardItem(
        //               label: categories[index].name,
        //               selected: selectedCardIndex == index,
        //               onTap: () =>
        //                   cubit.onCardSelected(index, categories[index].id),
        //             );
        //           },
        //         ),
        //       );
        //     }
        //   },
        //
        //   orElse: () => const SizedBox.shrink(),
        // );
      },
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../logic/device_cubit/device_cubit.dart';
// import '../../logic/device_cubit/device_state.dart';
// import 'card_item.dart';
// import 'package:flutter_animate/flutter_animate.dart';
//
// class CardItemListView extends StatelessWidget {
//   const CardItemListView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return  BlocBuilder<DeviceCubit, DeviceState>(
//       builder: (context, state) {
//         final cubit = context.read<DeviceCubit>();
//
//         return state.maybeWhen(
//
//           /// ================= Loading Categories =================
//           getCategoriesLoading: () => SizedBox(
//             height: 36.h,
//             child: ListView.separated(
//               scrollDirection: Axis.horizontal,
//               itemCount: 5,
//               separatorBuilder: (_, _) => SizedBox(width: 8.w),
//               itemBuilder: (_, index) {
//                 return Container(
//                   width: 90.w,
//                   height: 36.h,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20.r),
//                     gradient: const LinearGradient(
//                       colors: [
//                         AppColors.labelsColor,
//                         AppColors.primaryColor,
//                       ],
//                     ),
//                   ),
//                 )
//                     .animate(onPlay: (controller) => controller.repeat())
//                     .shimmer(duration: 300.ms);
//               },
//             ),
//           ),
//
//           /// ================= Categories Success =================
//           getCategoriesSuccess: (categories, selectedCardIndex, showLocation,_,_) {
//             return SizedBox(
//               height: 36.h,
//               child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: categories.length,
//                 separatorBuilder: (_, _) => SizedBox(width: 8.w),
//                 itemBuilder: (_, index) {
//                   return CardItem(
//                     label: categories[index].name,
//                     selected: selectedCardIndex == index,
//                     onTap: () =>
//                         cubit.onCardSelected(index, categories[index].id),
//                   );
//                 },
//               ),
//             );
//           },
//
//           /// ================= Devices Success =================
//           getDevicesSuccess: (devices, selectedCardIndex, showLocation) {
//             if (showLocation) {
//               final locations = cubit.allDevices
//                   .map((device) => device.location.trim())
//                   .toSet()
//                   .toList();
//
//               return SizedBox(
//                 height: 36.h,
//                 child: ListView.separated(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: locations.length,
//                   separatorBuilder: (_, _) => SizedBox(width: 8.w),
//                   itemBuilder: (_, index) {
//                     return CardItem(
//                       label: locations[index],
//                       selected: selectedCardIndex == index,
//                       onTap: () =>
//                           cubit.onCardSelected(index, locations[index]),
//                     );
//                   },
//                 ),
//               );
//             } else {
//               final categories = cubit.allCategories;
//
//               return SizedBox(
//                 height: 36.h,
//                 child: ListView.separated(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: categories.length,
//                   separatorBuilder: (_, _) => SizedBox(width: 8.w),
//                   itemBuilder: (_, index) {
//                     return CardItem(
//                       label: categories[index].name,
//                       selected: selectedCardIndex == index,
//                       onTap: () =>
//                           cubit.onCardSelected(index, categories[index].id),
//                     );
//                   },
//                 ),
//               );
//             }
//           },
//
//           orElse: () => const SizedBox.shrink(),
//         );
//       },
//     );
//   }
// }
