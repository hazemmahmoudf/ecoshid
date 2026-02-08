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
    required Color backgroundStartColor, // ← للـ gradient
    required Color backgroundEndColor, // ← للـ gradient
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
      barrierColor: Colors.black.withValues(alpha: 0.6),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              height: MediaQuery.of(context).size.height * heightFactor,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  radius: 1.0,
                  center: Alignment.topCenter,
                  colors: [backgroundStartColor, backgroundEndColor],
                ),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(borderRadius),
                ),
              ),
              child: Column(
                children: [
                  // Drag Handle
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 8),
                    child: Container(
                      width: 42,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  // Title
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Select Month & Year',
                          style: TextStyle(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                        ),
                        Icon(
                          Icons.calendar_month_rounded,
                          color: primaryColor,
                          size: 28,
                        ),
                      ],
                    ),
                  ),

                  Divider(
                    color: Colors.white.withValues(alpha: 0.15),
                    height: 1,
                    thickness: 0.8,
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Month', style: _sectionStyle(textColor)),
                          SizedBox(height: 10.h),
                          _HorizontalSelector(
                            items: DataConstants.months,
                            selectedIndex: selectedMonth,
                            onSelect: (i) => setState(() => selectedMonth = i),
                            selectedColor: selectedItemColor,
                            textColor: textColor,
                            unselectedColor: unselectedTextColor,
                            itemFontSize: itemFontSize,
                            initialIndex: selectedMonth,
                          ),
                          const Gap(15),
                          Text('Year', style: _sectionStyle(textColor)),
                          const SizedBox(height: 12),
                          _HorizontalSelector(
                            items: years.map((y) => y.toString()).toList(),
                            selectedIndex: years.indexOf(selectedYear),
                            onSelect: (i) =>
                                setState(() => selectedYear = years[i]),
                            selectedColor: selectedItemColor,
                            textColor: textColor,
                            unselectedColor: unselectedTextColor,
                            itemFontSize: itemFontSize,
                            initialIndex: years.indexOf(selectedYear),
                          ),

                          const Spacer(),
                        ],
                      ),
                    ),
                  ),

                  // Buttons
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                    child: Row(
                      children: [
                        Expanded(
                          child: _ActionButton(
                            text: 'Cancel',
                            color: Colors.grey.withValues(alpha: 0.2),
                            textColor: unselectedTextColor,
                            height: buttonHeight,
                            fontSize: buttonFontSize,
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _ActionButton(
                            text: 'Done',
                            color: primaryColor,
                            textColor: Colors.white,
                            height: buttonHeight,
                            fontSize: buttonFontSize,
                            onPressed: () {
                              onDateSelected(
                                DateTime(selectedYear, selectedMonth + 1),
                              );
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static TextStyle _sectionStyle(Color color) =>
      TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: color);
}

class _HorizontalSelector extends StatefulWidget {
  // نفس الـ parameters اللي قبل كده
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final Color selectedColor;
  final Color textColor;
  final Color unselectedColor;
  final double itemFontSize;
  final int initialIndex;

  const _HorizontalSelector({
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
    required this.selectedColor,
    required this.textColor,
    required this.unselectedColor,
    required this.itemFontSize,
    required this.initialIndex,
  });

  @override
  State<_HorizontalSelector> createState() => _HorizontalSelectorState();
}

class _HorizontalSelectorState extends State<_HorizontalSelector> {
  late ScrollController _controller;
  final List<GlobalKey> _keys = [];

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _keys.addAll(List.generate(widget.items.length, (_) => GlobalKey()));
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
  }

  void _scrollToSelected() {
    if (!_controller.hasClients) return;

    final selectedKey = _keys[widget.selectedIndex];
    if (selectedKey.currentContext == null) return;

    final RenderBox box =
        selectedKey.currentContext!.findRenderObject() as RenderBox;
    final RenderBox listBox = context.findRenderObject() as RenderBox;

    final position = box.localToGlobal(Offset.zero, ancestor: listBox);
    final offset =
        position.dx + (box.size.width / 2) - (listBox.size.width / 2);

    _controller.animateTo(
      (offset + _controller.offset).clamp(
        0.0,
        _controller.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void didUpdateWidget(covariant _HorizontalSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex) {
      _scrollToSelected();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: widget.items.length,
        itemBuilder: (context, index) {
          final isSelected = index == widget.selectedIndex;
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () => widget.onSelect(index),
              child: Container(
                key: _keys[index], // ← ده اللي هيخلينا نحسب الموقع بدقة
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 280),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? widget.selectedColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isSelected
                          ? Colors.transparent
                          : Colors.white.withValues(alpha: 0.15),
                      width: 1.4,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      widget.items[index],
                      style: TextStyle(
                        color: isSelected
                            ? widget.textColor
                            : widget.unselectedColor,
                        fontSize: widget.itemFontSize,
                        fontWeight: isSelected
                            ? FontWeight.w800
                            : FontWeight.w500,
                      ),
                    ),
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

class _ActionButton extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  final double height;
  final double fontSize;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.text,
    required this.color,
    required this.textColor,
    required this.height,
    required this.fontSize,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
