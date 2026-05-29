// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../constants/data_constants.dart';

enum DatePickerView { year, month, day }

void showCustomDatePicker({
  required BuildContext context,
  required TextEditingController controller,
  required void Function(String) onDateSelected,
  String title = 'Select Date',
  String initialDateIso = '',
  bool isOnlyFirstFiveDays = false,
  bool isMonthYearOnly = false,
  bool showBlur = false,
  int yearsBack = 10,
  int yearsForward = 10,
}) {
  DateTime now = DateTime.now();
  DateTime initialDate;
  
  try {
    if (initialDateIso.isNotEmpty) {
      if (initialDateIso.contains('-') && initialDateIso.split('-').length == 2) {
        initialDate = DateTime.parse("$initialDateIso-01");
      } else {
        initialDate = DateTime.parse(initialDateIso);
      }
    } else {
      initialDate = now;
    }
  } catch (_) {
    initialDate = now;
  }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    barrierColor: Colors.black.withOpacity(showBlur ? 0.3 : 0.6),
    builder: (_) {
      Widget content = _ModernDatePickerContent(
        title: title,
        initialDate: initialDate,
        isOnlyFirstFiveDays: isOnlyFirstFiveDays,
        isMonthYearOnly: isMonthYearOnly,
        yearsBack: yearsBack,
        yearsForward: yearsForward,
        onDateSelected: (selectedDate) {
          controller.text =
              "${selectedDate.day.toString().padLeft(2, '0')}/"
              "${selectedDate.month.toString().padLeft(2, '0')}/"
              "${selectedDate.year}";

          String formattedDate =
              "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";

          onDateSelected(formattedDate);
        },
      );

      if (showBlur) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
          child: content,
        );
      }
      return content;
    },
  );
}

class _ModernDatePickerContent extends StatefulWidget {
  final String title;
  final DateTime initialDate;
  final bool isOnlyFirstFiveDays;
  final bool isMonthYearOnly;
  final int yearsBack;
  final int yearsForward;
  final ValueChanged<DateTime> onDateSelected;

  const _ModernDatePickerContent({
    required this.title,
    required this.initialDate,
    required this.isOnlyFirstFiveDays,
    required this.isMonthYearOnly,
    required this.yearsBack,
    required this.yearsForward,
    required this.onDateSelected,
  });

  @override
  State<_ModernDatePickerContent> createState() => _ModernDatePickerContentState();
}

class _ModernDatePickerContentState extends State<_ModernDatePickerContent> {
  late int selectedDay;
  late int selectedMonth;
  late int selectedYear;
  late List<int> years;
  late DatePickerView _currentView;
  late ScrollController _yearScrollController;

  @override
  void initState() {
    super.initState();
    int currentYear = DateTime.now().year;
    years = List.generate(widget.yearsBack + widget.yearsForward + 1, (i) => currentYear - widget.yearsBack + i);
    
    selectedYear = widget.initialDate.year;
    selectedMonth = widget.initialDate.month - 1;
    selectedDay = widget.initialDate.day;

    if (!years.contains(selectedYear)) {
      years.add(selectedYear);
      years.sort();
    }

    if (widget.isOnlyFirstFiveDays && selectedDay > 5) selectedDay = 1;

    if (widget.isMonthYearOnly) {
      _currentView = DatePickerView.month;
    } else if (widget.yearsBack > 15) {
      _currentView = DatePickerView.year;
    } else {
      _currentView = DatePickerView.month;
    }

    int yearIndex = years.indexOf(selectedYear);
    double initialOffset = 0;
    if (yearIndex != -1) {
      double itemWidth = (ScreenUtil().screenWidth - 64.w) / 4;
      double rowHeight = (itemWidth / 2.2) + 8.h;
      initialOffset = (yearIndex ~/ 4) * rowHeight;
    }
    _yearScrollController = ScrollController(initialScrollOffset: initialOffset);
  }

  @override
  void dispose() {
    _yearScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 16.h),
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 15, spreadRadius: 2)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 35.w, height: 3.5.h,
            decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)),
          ),
          Gap(10.h),
          Text(widget.title, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.white)),
          Gap(12.h),
          
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                _buildTab(DatePickerView.year, selectedYear.toString()),
                _buildTab(DatePickerView.month, DataConstants.months[selectedMonth].substring(0, 3)),
                if (!widget.isMonthYearOnly)
                  _buildTab(DatePickerView.day, selectedDay.toString()),
              ],
            ),
          ),
          
          Gap(15.h),
          
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: SizedBox(
              key: ValueKey(_currentView),
              height: widget.isMonthYearOnly ? 130.h : 150.h,
              child: _buildPickerContent(),
            ),
          ),
          
          Gap(15.h),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final day = widget.isMonthYearOnly ? 1 : selectedDay;
                widget.onDateSelected(DateTime(selectedYear, selectedMonth + 1, day));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                elevation: 0,
              ),
              child: Text('Done', style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(DatePickerView view, String label) {
    bool isSelected = _currentView == view;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentView = view),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white38,
              fontSize: 11.sp,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPickerContent() {
    switch (_currentView) {
      case DatePickerView.year:
        return GridView.builder(
          controller: _yearScrollController,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, mainAxisSpacing: 8.h, crossAxisSpacing: 8.w, childAspectRatio: 2.2,
          ),
          itemCount: years.length,
          itemBuilder: (context, index) => _buildItem(years[index].toString(), years[index] == selectedYear, () {
            setState(() {
              selectedYear = years[index];
              _currentView = DatePickerView.month;
            });
          }),
        );
      case DatePickerView.month:
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, mainAxisSpacing: 8.h, crossAxisSpacing: 8.w, childAspectRatio: 2.8,
          ),
          itemCount: 12,
          itemBuilder: (context, index) => _buildItem(DataConstants.months[index], index == selectedMonth, () {
            setState(() {
              selectedMonth = index;
              if (!widget.isMonthYearOnly) {
                _currentView = DatePickerView.day;
              }
            });
          }),
        );
      case DatePickerView.day:
        int daysInMonth = DateTime(selectedYear, selectedMonth + 2, 0).day;
        int count = widget.isOnlyFirstFiveDays ? 5 : daysInMonth;
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7, mainAxisSpacing: 6.h, crossAxisSpacing: 6.w, childAspectRatio: 1.1,
          ),
          itemCount: count,
          itemBuilder: (context, index) => _buildItem((index + 1).toString(), (index + 1) == selectedDay, () {
            setState(() => selectedDay = index + 1);
          }),
        );
    }
  }

  Widget _buildItem(String text, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor.withOpacity(0.1) : Colors.white.withOpacity(0.02),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.white.withOpacity(0.04),
            width: isSelected ? 1.2 : 1,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? AppColors.primaryColor : Colors.white60,
            fontSize: 10.sp,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
