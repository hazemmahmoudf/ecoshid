import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'card_item.dart';

class CardItemListView extends StatelessWidget {
  const CardItemListView({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemTap,
    this.height = 35,
  });

  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onItemTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (context, index) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          return CardItem(
            label: items[index],
            selected: selectedIndex == index,
            onTap: () => onItemTap(index),
          );
        },
      ),
    );
  }
}
