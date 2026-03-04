import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:device_preview/device_preview.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/connectivity_wrapper.dart';

class Ecoshid extends StatelessWidget {
  const Ecoshid({super.key});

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
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(1.0)),
                child: BlocProvider(
                  create: (context) =>
                      getIt<DeviceCubit>()..getDevices(),
                  child: ConnectivityWrapper(child: child!),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
