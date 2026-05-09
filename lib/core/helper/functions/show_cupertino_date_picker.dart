import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showCupertinoDatePickerFlexible({
  required BuildContext context,
  required TextEditingController controller,
  required void Function(String) onDateSelected,
  String initialDateIso = '',
  final bool isBOD = true,
  final bool sendFullDate = true,
  DateTime? minimumDate,
  DateTime? maximumDate,
}) {
  DateTime now = DateTime.now();
  DateTime selectedDate = initialDateIso.isNotEmpty
      ? DateTime.tryParse(
      sendFullDate ? initialDateIso : "$initialDateIso-01") ??
      now
      : (minimumDate ?? now);
  
  // Ensure selectedDate is within bounds
  if (minimumDate != null && selectedDate.isBefore(minimumDate)) {
    selectedDate = minimumDate;
  }
  if (maximumDate != null && selectedDate.isAfter(maximumDate)) {
    selectedDate = maximumDate;
  }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) {
      return Container(
        height: 320,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.kColor,
              AppColors.backGroundColor,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius:
          const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),

            /// drag handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white30,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 10),

            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ),

                  const Text(
                    "Select Date",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      /// 👇 دايمًا نعرض اليوم للمستخدم
                      controller.text =
                      "${selectedDate.day.toString().padLeft(2, '0')}/"
                          "${selectedDate.month.toString().padLeft(2, '0')}/"
                          "${selectedDate.year}";

                      String formattedDate;

                      if (sendFullDate) {
                        /// 📅 كامل (لشاشات تانية)
                        formattedDate =
                        "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";
                      } else {
                        /// 📊 شهر بس (للـ plan)
                        formattedDate =
                        "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
                      }

                      onDateSelected(formattedDate);

                      Navigator.pop(context);
                    },
                    child: const Text("Done"),
                  ),
                ],
              ),
            ),

            const Divider(color: Colors.white24),

            Expanded(
              child: CupertinoTheme(
                data: const CupertinoThemeData(
                  brightness: Brightness.dark,
                ),
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: selectedDate,
                  maximumDate: maximumDate ?? (isBOD
                      ? DateTime.now()
                      : DateTime.now().add(const Duration(days: 365 * 10))),
                  minimumDate: minimumDate ?? DateTime(2000),
                  onDateTimeChanged: (date) {
                    selectedDate = date;
                  },
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}