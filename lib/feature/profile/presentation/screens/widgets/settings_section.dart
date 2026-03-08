// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../data/model/tile_row_model.dart';
import 'settings_item_row.dart';

class SettingsSection extends StatelessWidget {
  final List<TileRowModel> items;

  const SettingsSection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.bgCardColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.labelsColor, width: 1),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          return Column(
            children: [
              if (index != 0) Divider(color: Colors.grey.withOpacity(0.4)),
              SettingsItemRow(item: items[index]),
            ],
          );
        }),
      ),
    );
  }
}
