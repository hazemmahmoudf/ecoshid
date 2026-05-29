import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/utils/date_extensions.dart';
import '../../../admin/data/models/location_data.dart';
import '../../../admin/logic/locations_cubit/locations_cubit.dart';
import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';
import 'card_item.dart';

class LocationFilter extends StatefulWidget {
  const LocationFilter({super.key});

  @override
  State<LocationFilter> createState() => _LocationFilterState();
}

class _LocationFilterState extends State<LocationFilter> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToIndex(int index) {
    if (!_scrollController.hasClients) return;

    final double targetScroll = index * 110.w;

    _scrollController.animateTo(
      targetScroll,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDevicesCubit, AllDevicesState>(
      builder: (context, allDevicesState) {
        final allDevicesCubit = context.read<AllDevicesCubit>();

        final bool isDevicesLoading = allDevicesState.maybeWhen(loading: () => true, orElse: () => false);

        return BlocBuilder<LocationsCubit, LocationsState>(
          builder: (context, state) {
            return state.maybeWhen(
              success: (locations) {
                if (isDevicesLoading) {
                  return _buildList(_dummyLocations, true, allDevicesCubit, null);
                }

                final filtered = locations.where((l) => allDevicesCubit.hasDevicesInLocation(l.id)).toList();
                final selectedId = allDevicesCubit.selectedLocation;

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;

                  if (selectedId == null) {
                    _scrollToIndex(0);
                  } else {
                    final index = filtered.indexWhere((l) => l.id == selectedId);
                    if (index != -1) _scrollToIndex(index + 1);
                  }
                });

                return _buildList(filtered, false, allDevicesCubit, selectedId);
              },
              orElse: () => _buildList(_dummyLocations, true, allDevicesCubit, null),
            );
          },
        );
      },
    );
  }

  Widget _buildList(List<LocationData> locations, bool isLoading, AllDevicesCubit cubit, String? selectedId) {
    return Skeletonizer(
      enabled: isLoading,
      child: ListView.separated(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: locations.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CardItem(
              label: "All Locations",
              selected: selectedId == null,
              onTap: () => cubit.clearLocation(),
            );
          }

          final location = locations[index - 1];

          return CardItem(
            label: location.name.toString().toTitleCase(),
            selected: selectedId == location.id,
            onTap: () => cubit.filterByLocation(location.id),
          );
        },
      ),
    );
  }

  static final List<LocationData> _dummyLocations = List.generate(
    5,
    (index) => LocationData(id: "$index", name: "Location $index", createdAt: "", updatedAt: "", version: 0),
  );
}
