import 'package:ecoshid/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:device_preview/device_preview.dart';
import 'package:toastification/toastification.dart';
import 'core/helper/notification_service.dart';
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
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    await NotificationService().initialize(
      onMessageTapped: (message) async {
           AppRouter.router.push(Routes.mainLayout, extra: {'initialIndex': 0});

      },
      onNewNotification: () {
        // This will be handled by the NotificationScreen itself
      },
    );
  }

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
                final mediaQuery = MediaQuery.of(context);

                final clampedScale = mediaQuery.textScaler.scale(1).clamp(1.2, 1.8);

                return MediaQuery(
                  data: mediaQuery.copyWith(
                    textScaler: TextScaler.linear(clampedScale),
                  ),
                  child: DevicePreview.appBuilder(
                    context,
                    ConnectivityWrapper(
                      child: child ?? const SizedBox(),
                    ),
                  ),
                );
              }
          );
        },
      ),
    );
  }
}