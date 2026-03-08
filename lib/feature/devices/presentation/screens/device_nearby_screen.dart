// // ignore_for_file: deprecated_member_use
//
// import 'package:ecoshid/core/constants/app_colors.dart';
// import 'package:ecoshid/core/constants/app_icons.dart';
// import 'package:ecoshid/core/helper/functions/box_decoation.dart';
// import 'package:ecoshid/core/widgets/app_background.dart';
// import 'package:ecoshid/core/widgets/custom_app_bar.dart';
// import 'package:ecoshid/core/widgets/custom_button.dart';
// import 'package:ecoshid/core/widgets/icon_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../screens/connecting_screen.dart';
//
//
// class DeviceNearbyScreen extends StatelessWidget {
//   const DeviceNearbyScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: AppBackground(
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.only(top: 24,right: 16,left: 16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const CustomAppBar(label: 'Devices Nearby'),
//                 SizedBox(height: 30.h),
//                 Text(
//                   'Select a device to connect:',
//                   style: Theme.of(context).textTheme.labelMedium,
//                 ),
//                 SizedBox(height: 16.h),
//                 Container(
//                   decoration: kBoxDecoration(
//                     boxShadowColor: AppColors.primaryTextColor.withOpacity(0.1),
//                     hasBoxShadow: true,
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         IconWidget(
//                           isActive: true,
//                           icon: AppIcons.tvNews,
//                           borderRadius: 50.r,
//                           width: 38.w,
//                           height: 38.h,
//                         ),
//                         SizedBox(width: 10.w),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Smart TV',
//                               style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                                 color: Colors.white,
//                               ),
//                             ),
//                             SizedBox(height: 4.h),
//                             Text(
//                               'Ready to Connect',
//                               style: Theme.of(context).textTheme.labelSmall!.copyWith(
//                                 //fontSize: 14.sp,
//                                 fontWeight: FontWeight.bold,
//                                 color: AppColors.secondaryColor,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const Spacer(),
//                         CustomButton(
//                           borderRadius: 20,
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const ConnectingScreen(),
//                               ),
//                             );
//                           },
//                           expand: false,
//                           child: Text(
//                             'Connect',
//                             style: Theme.of(context).textTheme.labelLarge,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
