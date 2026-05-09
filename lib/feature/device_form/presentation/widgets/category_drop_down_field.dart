import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/feature/add_update_device/logic/device_form/device_form_cubit.dart';
import 'package:ecoshid/feature/admin/data/models/category_data.dart';
import 'package:ecoshid/feature/admin/logic/categories_cubit/categories_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'custom_drop_down_field.dart';

class CategoryDropDownField extends StatelessWidget {
  const CategoryDropDownField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, catState) {
        final List<CategoryData> apiCategories = catState.maybeWhen(
          success: (categories) => categories,
          orElse: () => <CategoryData>[],
        );

        final selectedCategory = context.select<DeviceFormCubit, CategoryData?>(
          (cubit) => cubit.state.selectedCategory,
        );

        // نضمن إن القيمة المختارة موجودة في اللستة حتى لو الـ API لسه بيحمل
        List<CategoryData> items = List.from(apiCategories);
        if (selectedCategory != null && !items.any((cat) => cat.id == selectedCategory.id)) {
          items.add(selectedCategory);
        }

        return CustomDropdownField<CategoryData>(
          label: "Category",
          items: items,
          hint: "Select category",
          itemLabel: (category) => category.name,
          value: selectedCategory != null 
              ? items.firstWhere((cat) => cat.id == selectedCategory.id, orElse: () => selectedCategory)
              : null,
          validator: (value) =>
              Validators.validateSelector(value?.name, "category"),
          onChanged: (category) {
            if (category == null) return;
            context.read<DeviceFormCubit>().selectCategory(category);
          },
        );
      },
    );
  }
}
