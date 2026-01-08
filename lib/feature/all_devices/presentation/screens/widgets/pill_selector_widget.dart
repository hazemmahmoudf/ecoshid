import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'pill_select_table.dart';

class PillSelectorWidget extends StatelessWidget {
  const PillSelectorWidget({
    super.key,
    required this.showLocation,
    required this.onSelect,
  });

  final bool showLocation;
  final ValueChanged<bool> onSelect; // true = Location, false = Category

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PillSelectable(
            label: 'Location',
            selected: showLocation,
            onTap: () {
              onSelect(true);
            },
          ),
          SizedBox(width: 16.w),
          PillSelectable(
            label: 'Category',
            selected: !showLocation,
            onTap: () {
              onSelect(false);
            },
          ),
        ],
      ),
    );
  }
}
