import 'package:ecoshid/feature/devices/logic/device/device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/request_state.dart';
import '../../logic/category/category_cubit.dart';
import '../../logic/category/category_state.dart';
import '../../logic/device/device_state.dart';
import '../../logic/location/location_cubit.dart';
import '../../logic/location/location_state.dart';
import 'card_item.dart';

class FilterSection extends StatefulWidget {
  const FilterSection({super.key});

  @override
  State<FilterSection> createState() => _FilterSectionState();
}

class _FilterSectionState extends State<FilterSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<DeviceCubit, DeviceState>(
          buildWhen: (previous, current) =>
              previous.filterType != current.filterType ||
              previous.getDevicesStatus != current.getDevicesStatus ||
              previous.allDevices != current.allDevices ||
              previous.filteredDevices != current.filteredDevices,
          builder: (context, state) {
            return Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      context.read<DeviceCubit>().changeFilterType(
                        FilterType.location,
                      );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 45.h,
                      decoration: BoxDecoration(
                        color: state.filterType == FilterType.location
                            ? AppColors.secondaryColor
                            : AppColors.background2Color.withValues(alpha: 0.1),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(25),
                          topLeft: Radius.circular(25),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Location",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      context.read<DeviceCubit>().changeFilterType(
                        FilterType.category,
                      );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 45.h,
                      decoration: BoxDecoration(
                        color: state.filterType == FilterType.category
                            ? AppColors.secondaryColor
                            : AppColors.background2Color.withValues(alpha: 0.1),
                        borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Category",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const Gap(24),
        BlocBuilder<DeviceCubit, DeviceState>(
          buildWhen: (previous, current) =>
              previous.filterType != current.filterType ||
              previous.selectedCategoryId != current.selectedCategoryId ||
              previous.selectedLocationId != current.selectedLocationId ||
              previous.allDevices != current.allDevices,
          builder: (context, deviceState) {
            if (deviceState.filterType == FilterType.category) {
              return BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, categoryState) {
                  // فلترة التصنيفات اللي ليها أجهزة فعلاً
                  final usedCategoryIds = deviceState.allDevices
                      .map((d) => d.category.id)
                      .toSet();

                  final categories = categoryState.categories
                      .where((c) => usedCategoryIds.contains(c.id))
                      .toList();

                  return SizedBox(
                    height: 40.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length + 1,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return CardItem(
                            label: "All Categories",
                            selected: deviceState.selectedCategoryId == null,
                            onTap: () {
                              context.read<DeviceCubit>().showAllDevices();
                            },
                          );
                        }

                        final category = categories[index - 1];
                        return CardItem(
                          label: category.name,
                          selected:
                              deviceState.selectedCategoryId == category.id,
                          onTap: () {
                            context.read<DeviceCubit>().filterByCategory(
                              category.id,
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              );
            } else {
              return BlocBuilder<LocationCubit, LocationState>(
                builder: (context, locationState) {
                  // فلترة الأماكن اللي ليها أجهزة فعلاً
                  final usedLocationIds = deviceState.allDevices
                      .map((d) => d.location.id)
                      .toSet();

                  final locations = locationState.locations
                      .where((l) => usedLocationIds.contains(l.id))
                      .toList();

                  if (locationState.getLocationsStatus ==
                      RequestState.loading) {
                    return Skeletonizer(
                      enabled: true,
                      child: listCardLoading(),
                    );
                  }

                  return SizedBox(
                    height: 40.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: locations.length + 1,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return CardItem(
                            label: "All Locations",
                            selected: deviceState.selectedLocationId == null,
                            onTap: () {
                              context.read<DeviceCubit>().showAllDevices();
                            },
                          );
                        }

                        final location = locations[index - 1];
                        return CardItem(
                          label: location.name,
                          selected:
                              deviceState.selectedLocationId == location.id,
                          onTap: () {
                            context.read<DeviceCubit>().filterByLocation(
                              location.id,
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              );
            }
          },
        ),
      ],
    );
  }
}

Widget listCardLoading() {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: List.generate(
        5,
        (i) => const Padding(
          padding: EdgeInsets.only(left: 15, bottom: 5, top: 5),
          child: CardItem(label: "         ", selected: false),
        ),
      ),
    ),
  );
}
