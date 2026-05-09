import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:device_preview/device_preview.dart';
import 'package:toastification/toastification.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/connectivity_wrapper.dart';

class Ecoshid extends StatelessWidget {
  const Ecoshid({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            locale: DevicePreview.locale(context),
            theme: AppTheme.darkTheme,
            routerConfig: AppRouter.router,
            builder: (context, child) {
              // إضافة EasyLoading.init() هنا
              child = EasyLoading.init()(context, child);
              
              return DevicePreview.appBuilder(
                context,
                ConnectivityWrapper(
                    child: child,
                  ),
              );
            },
          );
        },
      ),
    );
  }
}
