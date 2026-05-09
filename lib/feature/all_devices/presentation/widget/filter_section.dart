import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';
import 'category_filter.dart';
import 'filter_type_button.dart';
import 'location_filter.dart';

class FilterSection extends StatelessWidget {
  const FilterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDevicesCubit, AllDevicesState>(
      builder: (context, state) {
        final cubit = context.read<AllDevicesCubit>();

        final isCategory = cubit.isCategoryFilter;

        return Column(
          children: [
            Row(
              children: [
                FilterTypeButton(
                  label: "Location",
                  isSelected: !isCategory,
                  onTap: () => cubit.toggleFilterType(false),
                  isLeft: true,
                ),
                FilterTypeButton(
                  label: "Category",
                  isSelected: isCategory,
                  onTap: () => cubit.toggleFilterType(true),
                  isLeft: false,
                ),
              ],
            ),

            const Gap(20),

            SizedBox(
              height: 40.h,
              child: isCategory
                  ? const CategoryFilter()
                  : const LocationFilter(),
            ),
          ],
        );
      },
    );
  }
}