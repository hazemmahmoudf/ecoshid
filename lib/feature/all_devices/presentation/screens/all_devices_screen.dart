// lib/feature/all_devices/presentation/screens/all_devices_screen.dart
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/no_device_widget.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart'; 
import 'package:ecoshid/feature/all_devices/presentation/widget/filter_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../admin/logic/categories_cubit/categories_cubit.dart';
import '../../../admin/logic/locations_cubit/locations_cubit.dart';
import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';
import '../widget/device_grid_section.dart';

class AllDevicesScreen extends StatefulWidget {
  const AllDevicesScreen({super.key});

  @override
  State<AllDevicesScreen> createState() => _AllDevicesScreenState();
}

class _AllDevicesScreenState extends State<AllDevicesScreen> {
  late bool _wasRouteCurrent;

  @override
  void initState() {
    super.initState();
    _wasRouteCurrent = false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final routeIsCurrent = ModalRoute.of(context)?.isCurrent ?? false;

    if (routeIsCurrent && !_wasRouteCurrent) {
      _loadData();
    }

    _wasRouteCurrent = routeIsCurrent;
  }

  void _loadData() {
    context.read<AllDevicesCubit>().getAllDevices();
    context.read<CategoriesCubit>().fetchCategories();
    context.read<LocationsCubit>().fetchLocations();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDevicesCubit, AllDevicesState>(
      builder: (context, state) {
        final cubit = context.read<AllDevicesCubit>();

        final bool showNoDevice = state.maybeWhen(
          success: (devices, _, _, _) => cubit.allDevices.isEmpty,
          orElse: () => false,
        );

        return RefreshIndicator(
          color: AppColors.kColor,
          onRefresh: () async {
            _loadData();
          },
          child: showNoDevice
              ? SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: NoDeviceWidget(
              appBar: const CustomAppBar(
                label: 'Devices',
                showBackIcon: false,
                isDevices: true,
              ),
            ),
          )
              : CustomScrollView(
            cacheExtent: 0,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              const SliverToBoxAdapter(
                child: CustomAppBar(
                  label: 'Devices',
                  showBackIcon: false,
                  isDevices: true,
                ),
              ),
              state.maybeWhen(
                error: (errorModel) => SliverFillRemaining(
                  hasScrollBody: false,
                  child: WidgetFailure(
                    errorModel: errorModel,
                    onRetry: _loadData,
                  ),
                ),
                orElse: () => SliverMainAxisGroup(
                  slivers: [
                    SliverToBoxAdapter(child: SizedBox(height: 10.h)),
                    const SliverToBoxAdapter(child: FilterSection()),
                    SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                    const DeviceGridSection(),
                    const SliverToBoxAdapter(child: Gap(20)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
