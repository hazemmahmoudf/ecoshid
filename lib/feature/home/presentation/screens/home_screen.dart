import 'package:ecoshid/feature/home/presentation/screens/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../../plan/logic/plan/plan_cubit.dart';
import '../../../profile/logic/profile_cubit/profile_cubit.dart';
import '../../logic/home/home_cubit.dart';

class HomeScreen extends StatefulWidget {
  final bool isNewUser;
  final bool fromLogin;

  const HomeScreen({super.key, this.isNewUser = false, this.fromLogin = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  late bool _wasRouteCurrent;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _wasRouteCurrent = false;

    final profileCubit = context.read<ProfileCubit>();
    context.read<AllDevicesCubit>().getAllDevices();
    profileCubit.loadProfileFromCache();
    profileCubit.fetchAndCacheProfile();
    context.read<PlanCubit>().getCurrentPlan();

  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final routeIsCurrent = ModalRoute.of(context)?.isCurrent ?? false;

    if (routeIsCurrent && !_wasRouteCurrent) {
      context.read<HomeCubit>().getDashboard();
      context.read<AllDevicesCubit>().getAllDevices();
    }

    _wasRouteCurrent = routeIsCurrent;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (mounted) {
        context.read<HomeCubit>().getDashboard();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return HomeBody(isNewUser: widget.isNewUser);
  }
}
