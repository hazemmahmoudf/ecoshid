import 'package:ecoshid/core/utils/validators.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/category_model.dart';
import '../../logic/category/category_cubit.dart';
import '../../logic/category/category_state.dart';
import 'package:flutter/material.dart';

import 'custom_drop_down_field.dart';

class CategoryDropDownField extends StatelessWidget {
  const CategoryDropDownField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        return CustomDropdownField<CategoryModel>(
          label: "Category",
          items: state.categories.toList(),
          hint: "Select category",
          itemLabel: (category) => category.name,
          value: state.selectedCategory,
          validator: (value) => Validators.validateSelector(
            value?.name,
            "category",
          ),
          onChanged: (category) {
            if (category == null) return;
            context.read<CategoryCubit>().selectCategory(category);
          },
        );
      },
    );
  }
}
