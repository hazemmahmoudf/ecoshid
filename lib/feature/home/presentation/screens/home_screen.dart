import 'package:ecoshid/feature/home/presentation/screens/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/request_state.dart';
import '../../../devices/logic/device/device_cubit.dart';
import '../../../devices/logic/device/device_state.dart';
import '../../../profile/logic/profile_cubit/profile_cubit.dart';
import '../../logic/home/home_cubit.dart';

class HomeScreen extends StatefulWidget {
  final bool isNewUser;
  final bool fromLogin;

  const HomeScreen({
    super.key,
    this.isNewUser = false,
    this.fromLogin = false,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  late DeviceState previousDeviceState;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    final profileCubit = context.read<ProfileCubit>();
    profileCubit.loadProfileFromCache();
    profileCubit.fetchAndCacheProfile();

    final homeCubit = context.read<HomeCubit>();
    homeCubit.getDashboard();

    // Initialize previous state for comparison
    previousDeviceState = context.read<DeviceCubit>().state;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Refresh dashboard when app resumes (user might have added/deleted device in other screens)
    if (state == AppLifecycleState.resumed) {
      if (mounted) {
        context.read<HomeCubit>().getDashboard();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeviceCubit, DeviceState>(
      listener: (context, deviceState) {
        // Refresh dashboard when device is successfully created
        if (previousDeviceState.createDeviceStatus != deviceState.createDeviceStatus &&
            deviceState.createDeviceStatus == RequestState.success) {
          context.read<HomeCubit>().getDashboard();
        }

        // Refresh dashboard when device is successfully deleted
        if (previousDeviceState.deleteDeviceStatus != deviceState.deleteDeviceStatus &&
            deviceState.deleteDeviceStatus == RequestState.success) {
          context.read<HomeCubit>().getDashboard();
        }

        // Update previous state for next comparison
        previousDeviceState = deviceState;
      },
      child: HomeBody(
        isNewUser: widget.isNewUser,
      ),
    );
  }
}