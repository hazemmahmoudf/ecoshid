import 'package:ecoshid/feature/devices/logic/device/device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/utils/request_state.dart';
import '../../logic/device/device_state.dart';
import 'card_item.dart';
import 'filter_type_button.dart';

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
              previous.filterType != current.filterType,
          builder: (context, state) {
            return Row(
              children: [
                FilterTypeButton(
                  label: "Location",
                  isSelected: state.filterType == FilterType.location,
                  onTap: () => context.read<DeviceCubit>().changeFilterType(
                    FilterType.location,
                  ),
                  isLeft: true,
                ),
                FilterTypeButton(
                  label: "Category",
                  isSelected: state.filterType == FilterType.category,
                  onTap: () => context.read<DeviceCubit>().changeFilterType(
                    FilterType.category,
                  ),
                  isLeft: false,
                ),
              ],
            );
          },
        ),
        const Gap(20),
        BlocBuilder<DeviceCubit, DeviceState>(
          buildWhen: (previous, current) =>
              previous.filterType != current.filterType ||
              previous.selectedCategoryId != current.selectedCategoryId ||
              previous.selectedLocationId != current.selectedLocationId ||
              previous.getDevicesStatus != current.getDevicesStatus ||
              previous.activeCategories != current.activeCategories ||
              previous.activeLocations != current.activeLocations,
          builder: (context, state) {
            final bool isLoading =
                state.getDevicesStatus == RequestState.loading;
            if (isLoading) {
              return listCardLoading();
            }
            final isCategory = state.filterType == FilterType.category;
            final List<dynamic> items = isCategory
                ? state.activeCategories
                : state.activeLocations;

            final selectedId = isCategory
                ? state.selectedCategoryId
                : state.selectedLocationId;
            final allLabel = isCategory ? "All Categories" : "All Locations";
            return SizedBox(
              height: 40.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                itemCount: items.length + 1,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return CardItem(
                      label: allLabel,
                      selected: selectedId == null,
                      onTap: () => context.read<DeviceCubit>().showAllDevices(),
                    );
                  }
                  final item = items[index - 1];
                  return CardItem(
                    label: item.name,
                    selected: selectedId == item.id,
                    onTap: () {
                      if (isCategory) {
                        context.read<DeviceCubit>().filterByCategory(item.id);
                      } else {
                        context.read<DeviceCubit>().filterByLocation(item.id);
                      }
                    },
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Widget listCardLoading() {
    return Skeletonizer(
      enabled: true,
      child: SizedBox(
        height: 40.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) => CardItem(
            label: "Category Name",
            selected: index == 0,
            onTap: () {},
          ),
        ),
      ),
    );
  }
}
