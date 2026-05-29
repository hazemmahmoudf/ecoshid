import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/utils/date_extensions.dart';
import '../../../admin/data/models/category_data.dart';
import '../../../admin/logic/categories_cubit/categories_cubit.dart';
import '../../logic/all_devices/all_devices_cubit.dart';
import '../../logic/all_devices/all_devices_state.dart';
import 'card_item.dart';

class CategoryFilter extends StatefulWidget {
  const CategoryFilter({super.key});

  @override
  State<CategoryFilter> createState() => _CategoryFilterState();
}

class _CategoryFilterState extends State<CategoryFilter> {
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

        return BlocBuilder<CategoriesCubit, CategoriesState>(
          builder: (context, state) {
            return state.maybeWhen(
              success: (categories) {
                if (isDevicesLoading) {
                  return _buildList(_dummyCategories, true, allDevicesCubit, null);
                }

                final filtered = categories
                    .where((c) => allDevicesCubit.hasDevicesInCategory(c.id))
                    .toList();

                final selectedId = allDevicesCubit.selectedCategory;

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;

                  if (selectedId == null) {
                    _scrollToIndex(0);
                  } else {
                    final index = filtered.indexWhere((c) => c.id == selectedId);
                    if (index != -1) _scrollToIndex(index + 1);
                  }
                });

                return _buildList(filtered, false, allDevicesCubit, selectedId);
              },
              orElse: () => _buildList(_dummyCategories, true, allDevicesCubit, null),
            );
          },
        );
      },
    );
  }

  Widget _buildList(List<CategoryData> categories, bool isLoading, AllDevicesCubit cubit, String? selectedId) {
    return Skeletonizer(
      enabled: isLoading,
      child: ListView.separated(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: categories.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CardItem(
              label: "All Categories",
              selected: selectedId == null,
              onTap: () => cubit.clearCategory(),
            );
          }

          final category = categories[index - 1];
          return CardItem(
            label: category.name.toString().toTitleCase(),
            selected: selectedId == category.id,
            onTap: () => cubit.filterByCategory(category.id),
          );
        },
      ),
    );
  }

  static final List<CategoryData> _dummyCategories = List.generate(
    5,
        (index) => CategoryData(
        id: "$index",
        name: "Category $index",
        categoryIcon: "",
        createdAt: "",
        updatedAt: "",
        version: 0),
  );
}