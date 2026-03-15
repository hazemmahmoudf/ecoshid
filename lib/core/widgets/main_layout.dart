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
  
  // Cubit Instances
  late AuthCubit _authCubit;
  late DeviceCubit _deviceCubit;
  late LocationCubit _locationCubit;
  late CategoryCubit _categoryCubit;
  late ProfileCubit _profileCubit;
  late ReportsCubit _reportsCubit;

  bool hasToken = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: currentIndex);
    
    // Initialize Cubits from DI
    _authCubit = getIt<AuthCubit>();
    _deviceCubit = getIt<DeviceCubit>();
    _locationCubit = getIt<LocationCubit>();
    _categoryCubit = getIt<CategoryCubit>();
    _profileCubit = getIt<ProfileCubit>();
    _reportsCubit = getIt<ReportsCubit>();

    WidgetsBinding.instance.addObserver(this);

    if (widget.fromLogin) {
      setState(() {
        hasToken = true;
        isLoading = false;
      });
      _refreshAllData();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkTokenStatus().then((_) => _refreshAllData());
      });
    }
  }

  void _refreshAllData() {
    // نطلب البيانات يدوياً باستخدام المراجع المخزنة لضمان عملها في initState
    _deviceCubit.getDevices();
    _locationCubit.getLocations();
    _categoryCubit.getCategories();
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
    return const [
      HomeScreen(),
      ReportsScreen(),
      PlanScreen(),
      AllDevicesScreen(),
      ProfileScreen(),
    ];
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
        BlocProvider.value(value: _deviceCubit),
        BlocProvider.value(value: _locationCubit),
        BlocProvider.value(value: _categoryCubit),
        BlocProvider.value(value: _profileCubit),
        BlocProvider.value(value: _reportsCubit),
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
                      (screen) => Padding(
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
                      if (state.getDevicesStatus == RequestState.loading &&
                          index != 0) {
                        AppSnackBar.show(
                          context,
                          message: "Please wait for the devices to load",
                          backgroundColor: AppColors.errorColor,
                        );
                      } else {
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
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
