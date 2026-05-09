import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../admin/data/models/category_data.dart';
import '../../../admin/logic/categories_cubit/categories_cubit.dart';
import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';
import 'card_item.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDevicesCubit, AllDevicesState>(
      builder: (context, allDevicesState) {
        final allDevicesCubit = context.read<AllDevicesCubit>();

        final bool isDevicesLoading = allDevicesState.maybeWhen(loading: () => true, orElse: () => false);

        return BlocBuilder<CategoriesCubit, CategoriesState>(
          builder: (context, state) {
            return state.maybeWhen(
              success: (categories) {
                if (isDevicesLoading) {
                  return _buildList(_dummyCategories, true, allDevicesCubit);
                }

                final filtered = categories.where((c) => allDevicesCubit.hasDevicesInCategory(c.id)).toList();

                return _buildList(filtered, false, allDevicesCubit);
              },
              orElse: () => _buildList(_dummyCategories, true, allDevicesCubit),
            );
          },
        );
      },
    );
  }

  Widget _buildList(List<CategoryData> categories, bool isLoading, AllDevicesCubit cubit) {
    return Skeletonizer(
      enabled: isLoading,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: categories.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CardItem(
              label: "All Categories",
              selected: cubit.selectedCategory == null,
              onTap: () => cubit.clearCategory(),
            );
          }

          final category = categories[index - 1];

          return CardItem(
            label: category.name,
            selected: cubit.selectedCategory == category.id,
            onTap: () => cubit.filterByCategory(category.id),
          );
        },
      ),
    );
  }

  static final List<CategoryData> _dummyCategories = List.generate(
    5,
    (index) =>
        CategoryData(id: "$index", name: "Category $index", categoryIcon: "", createdAt: "", updatedAt: "", version: 0),
  );
}
