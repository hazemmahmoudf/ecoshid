import 'package:ecoshid/feature/home/logic/home/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../feature/auth/logic/login_cubit/auth_cubit.dart';
import '../../feature/devices/logic/category/category_cubit.dart';
import '../../feature/devices/logic/device/device_cubit.dart';
import '../../feature/devices/logic/location/location_cubit.dart';
import '../../feature/plan/logic/plan/plan_cubit.dart';
import '../../feature/profile/logic/profile_cubit/profile_cubit.dart';
import '../../feature/reports/presentation/cubit/reports_cubit.dart';
import '../di/dependency_injection.dart';
import 'main_layout_view.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({
    super.key,
    this.initialIndex = 0,
    this.fromLogin = false,
    this.isNewUser = false,
    this.successMessage,
  });

  final int initialIndex;
  final bool fromLogin;
  final bool isNewUser;
  final String? successMessage;

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  late final DeviceCubit _deviceCubit;
  late final CategoryCubit _categoryCubit;
  late final LocationCubit _locationCubit;
  late final ProfileCubit _profileCubit;
  late final ReportsCubit _reportsCubit;
  late final AuthCubit _authCubit;
  late final HomeCubit _homeCubit;
  late final PlanCubit _planCubit;

  @override
  void initState() {
    super.initState();
    _authCubit = getIt<AuthCubit>();
    _deviceCubit = getIt<DeviceCubit>()..getDevices();
    _categoryCubit = getIt<CategoryCubit>()..getCategories();
    _locationCubit = getIt<LocationCubit>()..getLocations();
    _profileCubit = getIt<ProfileCubit>();
    _reportsCubit = getIt<ReportsCubit>();
    _planCubit = getIt<PlanCubit>();
    _homeCubit = getIt<HomeCubit>();
  }

  @override
  void dispose() {

    _profileCubit.close();
    _reportsCubit.close();
    _authCubit.close();
    _planCubit.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _authCubit),
        BlocProvider.value(value: _deviceCubit),
        BlocProvider.value(value: _categoryCubit),
        BlocProvider.value(value: _locationCubit),
        BlocProvider.value(value: _profileCubit),
        BlocProvider.value(value: _reportsCubit),
        BlocProvider.value(value: _homeCubit),
        BlocProvider.value(value: _planCubit),
      ],
      child: MainLayoutView(
        initialIndex: widget.initialIndex,
        fromLogin: widget.fromLogin,
        isNewUser: widget.isNewUser,
        successMessage: widget.successMessage,
      ),
    );
  }
}
