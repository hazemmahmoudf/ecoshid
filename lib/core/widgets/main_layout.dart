import 'package:ecoshid/feature/admin/logic/categories_cubit/categories_cubit.dart';
import 'package:ecoshid/feature/home/logic/home/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../feature/admin/logic/locations_cubit/locations_cubit.dart';
import '../../feature/all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../feature/auth/logic/login_cubit/auth_cubit.dart';
import '../../feature/plan/logic/plan/plan_cubit.dart';
import '../../feature/profile/logic/profile_cubit/profile_cubit.dart';
import '../../feature/reports/logic/month_usage/month_usage_cubit.dart';
import '../../feature/reports/logic/monthly_consumption/monthly_consumption_cubit.dart';
import '../../feature/reports/logic/top_device/top_device_cubit.dart';
import '../../feature/reports/logic/weekly_consumption/weekly_consumption_cubit.dart';
import '../../feature/reports/logic/yearly_consumption/yearly_consumption_cubit.dart';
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
  late final ProfileCubit _profileCubit;
  late final ReportsCubit _reportsCubit;
  late final AuthCubit _authCubit;
  late final HomeCubit _homeCubit;
  late final PlanCubit _planCubit;
  late final AllDevicesCubit _allDevicesCubit;
  late final CategoriesCubit _categoriesCubit;
  late final LocationsCubit _locationsCubit;
  late final MonthlyConsumptionCubit _monthlyConsumptionCubit;
  late final WeeklyConsumptionCubit _weeklyConsumptionCubit;
  late final YearlyConsumptionCubit _yearlyConsumptionCubit;
  late final TopDeviceCubit _topDeviceCubit;
  late final MonthUsageCubit _monthUsageCubit;



  @override
  void initState() {
    super.initState();
    _authCubit = getIt<AuthCubit>();
    _profileCubit = getIt<ProfileCubit>();
    _reportsCubit = getIt<ReportsCubit>();
    _planCubit = getIt<PlanCubit>();
    _homeCubit = getIt<HomeCubit>();
    _allDevicesCubit = getIt<AllDevicesCubit>();
    _categoriesCubit = getIt<CategoriesCubit>();
    _locationsCubit = getIt<LocationsCubit>();
    _monthlyConsumptionCubit = getIt<MonthlyConsumptionCubit>();
    _weeklyConsumptionCubit = getIt<WeeklyConsumptionCubit>();
    _yearlyConsumptionCubit = getIt<YearlyConsumptionCubit>();
    _topDeviceCubit = getIt<TopDeviceCubit>();
    _monthUsageCubit = getIt<MonthUsageCubit>();

  }

  @override
  void dispose() {
    _profileCubit.close();
    _reportsCubit.close();
    _authCubit.close();
    _planCubit.close();
    _homeCubit.close();
    _allDevicesCubit.close();
    _categoriesCubit.close();
    _locationsCubit.close();
    _monthlyConsumptionCubit.close();
    _weeklyConsumptionCubit.close();
    _yearlyConsumptionCubit.close();
    _topDeviceCubit.close();
    _monthUsageCubit.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _authCubit),
        BlocProvider.value(value: _profileCubit),
        BlocProvider.value(value: _reportsCubit),
        BlocProvider.value(value: _homeCubit),
        BlocProvider.value(value: _planCubit),
        BlocProvider.value(value: _allDevicesCubit),
        BlocProvider.value(value: _categoriesCubit),
        BlocProvider.value(value: _locationsCubit),
        BlocProvider.value(value: _monthlyConsumptionCubit),
        BlocProvider.value(value: _weeklyConsumptionCubit),
        BlocProvider.value(value: _yearlyConsumptionCubit),
        BlocProvider.value(value: _topDeviceCubit),
        BlocProvider.value(value: _monthUsageCubit),
      ],
      child: MainLayoutView(
        initialIndex: widget.initialIndex,
        successMessage: widget.successMessage,
      ),
    );
  }
}
