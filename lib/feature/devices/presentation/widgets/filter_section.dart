import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_colors.dart';
import '../../logic/device_cubit/device_cubit.dart';
import '../../logic/device_cubit/device_state.dart';
import 'card_item.dart';

class FilterSection extends StatelessWidget {
  const FilterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.read<DeviceCubit>().changeFilterType(
                      FilterType.location,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 45.h,
                      decoration: BoxDecoration(
                        color: state.selectedFilter == FilterType.location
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
                    onTap: () => context.read<DeviceCubit>().changeFilterType(
                      FilterType.category,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 45.h,
                      decoration: BoxDecoration(
                        color: state.selectedFilter == FilterType.category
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
            ),
            const Gap(24),
            SizedBox(
              key: ValueKey(state.selectedFilter),
              height: 40.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: state.selectedFilter == FilterType.location
                    ? state.locations.length
                    : state.categories.length,
                itemBuilder: (context, index) {
                  if (state.selectedFilter == FilterType.location) {
                    final location = state.locations[index];
                    return CardItem(
                      label: location.name,
                      selected: state.selectedCardIndex == index,
                      onTap: () {
                        context.read<DeviceCubit>().onCardSelected(
                          index,
                          location.id,
                        );
                      },
                    );
                  } else {
                    final category = state.categories[index];
                    return CardItem(
                      label: category.name,
                      selected: state.selectedCardIndex == index,
                      onTap: () {
                        context.read<DeviceCubit>().onCardSelected(
                          index,
                          category.id,
                        );
                      },
                    );
                  }
                },
                separatorBuilder: (context, index) => const SizedBox(width: 8),
              ),
            ),
          ],
        );
      },
    );
  }
}
