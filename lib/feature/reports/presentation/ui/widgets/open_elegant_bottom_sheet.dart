// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/data_constants.dart';

class ElegantMonthYearPicker {
  static void show(
      BuildContext context, {
        DateTime? initialDate,
        required int minYear,
        required int maxYear,
        required Color primaryColor,
        required Color backgroundStartColor,
        required Color backgroundEndColor,
        required Color selectedItemColor,
        required Color textColor,
        required Color unselectedTextColor,
        required double borderRadius,
        required double heightFactor,
        required double titleFontSize,
        required double itemFontSize,
        required double buttonFontSize,
        required double buttonHeight,
        required ValueChanged<DateTime> onDateSelected,
      }) {
    final years = List.generate(maxYear - minYear + 1, (i) => minYear + i);

    int selectedMonth = (initialDate?.month ?? DateTime.now().month) - 1;
    int selectedYear =
        initialDate?.year.clamp(minYear, maxYear) ?? DateTime.now().year;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * heightFactor,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [backgroundStartColor, backgroundEndColor],
                ),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(borderRadius.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    Container(
                      width: 50.w,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    Gap(16.h),
                    // Header مع زرار Done
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Select Month & Year',
                            style: TextStyle(
                              fontSize: titleFontSize.sp,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              onDateSelected(DateTime(selectedYear, selectedMonth + 1));
                              Navigator.pop(context);
                            },
                            icon: Icon(
                              Icons.check_circle,
                              color: primaryColor,
                              size: 32.r,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Divider(
                      color: Colors.white.withValues(alpha: 0.15),
                      thickness: 1,
                    ),Gap(10),
                    Flexible(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Month',
                                style: _sectionStyle(textColor, 15.sp)),
                            Gap(12.h),
                            _HorizontalSelector(
                              items: DataConstants.months,
                              selectedIndex: selectedMonth,
                              onSelect: (i) => setState(() => selectedMonth = i),
                              selectedColor: selectedItemColor,
                              textColor: textColor,
                              unselectedColor: unselectedTextColor,
                              itemFontSize: itemFontSize.sp,
                            ),
                            Gap(24.h),
                            Text('Year',
                                style: _sectionStyle(textColor, 15.sp)),
                            Gap(12.h),
                            _HorizontalSelector(
                              items: years.map((y) => y.toString()).toList(),
                              selectedIndex: years.indexOf(selectedYear),
                              onSelect: (i) =>
                                  setState(() => selectedYear = years[i]),
                              selectedColor: selectedItemColor,
                              textColor: textColor,
                              unselectedColor: unselectedTextColor,
                              itemFontSize: itemFontSize.sp,
                            ),
                            Gap(20.h),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  static TextStyle _sectionStyle(Color color, double size) =>
      TextStyle(fontSize: size, fontWeight: FontWeight.w600, color: color);
}

// --- Horizontal Selector Widget ---
class _HorizontalSelector extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final Color selectedColor;
  final Color textColor;
  final Color unselectedColor;
  final double itemFontSize;

  const _HorizontalSelector({
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
    required this.selectedColor,
    required this.textColor,
    required this.unselectedColor,
    required this.itemFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: GestureDetector(
              onTap: () => onSelect(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                    colors: [selectedColor, selectedColor.withOpacity(0.7)],
                  )
                      : null,
                  color: isSelected ? null : Colors.transparent,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : Colors.white.withOpacity(0.15),
                    width: 1.5.w,
                  ),
                ),
                child: Text(
                  items[index],
                  style: TextStyle(
                    color: isSelected ? textColor : unselectedColor,
                    fontSize: itemFontSize,
                    fontWeight:
                    isSelected ? FontWeight.w800 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}