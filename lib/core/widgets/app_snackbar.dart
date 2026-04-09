// // ignore_for_file: deprecated_member_use
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../constants/app_colors.dart';
//
// class AppSnackBar {
//   static void show(
//     BuildContext context, {
//     required String message,
//     Duration duration = const Duration(seconds: 3),
//     Color? backgroundColor,
//   }) {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ScaffoldMessenger.of(context).clearSnackBars();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           duration: duration,
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           behavior: SnackBarBehavior.floating,
//           margin: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 35.h),
//           content: Container(
//             padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//             decoration: BoxDecoration(
//               color: backgroundColor ?? AppColors.primaryColor.withOpacity(0.4),
//               borderRadius: BorderRadius.circular(14.r),
//             ),
//             child: Text(
//               message,
//               textAlign: TextAlign.center,
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                 color: Colors.white,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }
