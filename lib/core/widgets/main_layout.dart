import 'package:ecoshid/core/utils/request_state.dart';
import 'package:ecoshid/feature/devices/logic/category/category_cubit.dart';
import 'package:ecoshid/feature/devices/logic/location/location_cubit.dart';
import 'package:ecoshid/feature/plan/presentation/screens/plan_screen.dart';
import 'package:ecoshid/feature/reports/presentation/cubit/reports_cubit.dart';
import 'package:ecoshid/feature/reports/presentation/ui/reports_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../feature/auth/logic/login_cubit/auth_cubit.dart';
import '../../feature/devices/logic/device/device_cubit.dart';
import '../../feature/devices/logic/device/device_state.dart';
import '../../feature/devices/presentation/screens/all_devices_screen.dart';
import '../../feature/home/presentation/screens/home_screen.dart';
import '../../feature/profile/logic/profile_cubit/profile_cubit.dart';
import '../../feature/profile/presentation/screens/profile_screen.dart';
import '../di/dependency_injection.dart';
import '../constants/app_colors.dart';
import '../networking/secure_storage_service.dart';
import 'app_background.dart';
import 'app_snackbar.dart';
import 'navigation_bar_widget.dart';

class MainLayout extends StatefulWidget {
  final int initialIndex;
  final bool fromLogin;

  const MainLayout({super.key, this.initialIndex = 0, this.fromLogin = false});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> with WidgetsBindingObserver {
  late int currentIndex;
  late PageController _pageController;
  late AuthCubit _authCubit;
  bool hasToken = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: currentIndex);
    _authCubit = getIt<AuthCubit>();
    WidgetsBinding.instance.addObserver(this);

    // If coming from login, we know user has a token
    if (widget.fromLogin) {
      setState(() {
        hasToken = true;
        isLoading = false;
      });
    } else {
      // Check token status immediately
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkTokenStatus();
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkTokenStatus();
    }
  }

  Future<void> _checkTokenStatus() async {
    final token = await SecureStorageService.instance.readAccessToken();
    final hasValidToken = token != null && token.isNotEmpty;

    if (mounted) {
      setState(() {
        hasToken = hasValidToken;
        isLoading = false;
      });
    }
  }

  List<Widget> _buildScreens() {
    return [
      const HomeScreen(),
      BlocProvider(
        create: (context) => getIt<ReportsCubit>(),
        child: const ReportsScreen(),
      ),
      const PlanScreen(),
      const AllDevicesScreen(),
      BlocProvider(
        create: (context) => getIt<AuthCubit>(),
        child: const ProfileScreen(),
      ),
    ];
  }

  @override
  void didUpdateWidget(covariant MainLayout oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialIndex != widget.initialIndex) {
      currentIndex = widget.initialIndex;
      _pageController.jumpToPage(currentIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: AppBackground(
          child: Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          ),
        ),
      );
    }

    final screens = _buildScreens();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _authCubit),
        BlocProvider(create: (_) => getIt<ProfileCubit>()),
        BlocProvider(create: (context) =>
        getIt<DeviceCubit>()
          ..getDevices()),
        BlocProvider(create: (_)=>getIt<CategoryCubit>()..getCategories()),
        BlocProvider(create: (_)=>getIt<LocationCubit>()..getLocations()),
      ],
      child: Scaffold(
        body: Stack(
          children: [
            AppBackground(
              child: PageView(
                controller: _pageController,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                children: screens
                    .map(
                      (screen) =>
                      Padding(
                        padding: EdgeInsets.only(
                          top: 60.h,
                          right: 16.w,
                          left: 16.w,
                        ),
                        child: screen,
                      ),
                )
                    .toList(),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: BlocBuilder<DeviceCubit, DeviceState>(
                builder: (context, state) {
                  return NavigationBarWidget(
                    currentIndex: currentIndex,
                    onTap: (index) {
                      if(state.getDevicesStatus==RequestState.loading&&index!=0){
                        AppSnackBar.show(
                          context,
                          message: "Please wait for the devices to load",
                            backgroundColor: AppColors.errorColor,
                        );
                      }else{
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );}
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
