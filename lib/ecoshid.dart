import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:device_preview/device_preview.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/connectivity_wrapper.dart';


class Ecoshid extends StatefulWidget {
  const Ecoshid({super.key});

  @override
  State<Ecoshid> createState() => _EcoshidState();
}

class _EcoshidState extends State<Ecoshid> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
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
            return DevicePreview.appBuilder(
              context,
              MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: const TextScaler.linear(1.0),
                ),
                child: ConnectivityWrapper(
                  child: child!,
                ),
              ),
            );
          },
        );
      },
    );
  }
}