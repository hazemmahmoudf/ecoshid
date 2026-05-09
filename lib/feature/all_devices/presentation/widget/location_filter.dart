import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../admin/data/models/location_data.dart';
import '../../../admin/logic/locations_cubit/locations_cubit.dart';
import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';
import 'card_item.dart';

class LocationFilter extends StatelessWidget {
  const LocationFilter({super.key});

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
                  return _buildList(_dummyLocations, true, allDevicesCubit);
                }

                final filtered = locations.where((l) => allDevicesCubit.hasDevicesInLocation(l.id)).toList();

                return _buildList(filtered, false, allDevicesCubit);
              },
              orElse: () => _buildList(_dummyLocations, true, allDevicesCubit),
            );
          },
        );
      },
    );
  }

  Widget _buildList(List<LocationData> locations, bool isLoading, AllDevicesCubit cubit) {
    return Skeletonizer(
      enabled: isLoading,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: locations.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CardItem(
              label: "All Locations",
              selected: cubit.selectedLocation == null,
              onTap: () => cubit.clearLocation(),
            );
          }

          final location = locations[index - 1];

          return CardItem(
            label: location.name,
            selected: cubit.selectedLocation == location.id,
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
