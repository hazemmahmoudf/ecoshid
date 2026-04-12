import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showCupertinoDatePickerFlexible({
  required BuildContext context,
  required TextEditingController controller,
  required void Function(String) onDateSelected,
  String initialDateIso = '',
  final bool isBOD = true, // Not used in this implementation but can be utilized for future enhancements
}) {
  DateTime selectedDate = initialDateIso.isNotEmpty
      ? DateTime.tryParse(initialDateIso) ??
            DateTime.now().subtract(const Duration(days: 365 * 18))
      : DateTime.now().subtract(const Duration(days: 365 * 18));
  showModalBottomSheet(
    context: context,
    backgroundColor: const Color.fromARGB(255, 7, 48, 25),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) {
      return SizedBox(
        height: 300,
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                  TextButton(
                    onPressed: () {
                      controller.text =
                          "${selectedDate.day.toString().padLeft(2, '0')}/"
                          "${selectedDate.month.toString().padLeft(2, '0')}/"
                          "${selectedDate.year}";

                      onDateSelected(
                        "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}",
                      );

                      Navigator.pop(context);
                    },
                    child: const Text("Done"),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: selectedDate,
                // Allow selecting future dates (up to 10 years from now)
                // Validation logic in Validators.planMonth() handles business rules
               maximumDate: isBOD ==false ? DateTime.now().add(const Duration(days: 365 * 10)) : DateTime.now(),
                // Allow selecting dates from 1900 onwards
                minimumDate: DateTime(1900),
                onDateTimeChanged: (date) {
                  selectedDate = date;
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}
