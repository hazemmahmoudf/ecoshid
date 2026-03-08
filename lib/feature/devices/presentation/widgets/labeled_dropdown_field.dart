// import 'package:flutter/material.dart';
// import 'custom_drop_down_field.dart';
//
// class LabeledDropdownField extends StatelessWidget {
//   final String label;
//   final String hint;
//   final List<String> items;
//   final String? value;
//   final Function(String?)? onChanged;
//   final String? Function(String?)? validator;
//   final InputDecoration decoration;
//   final Color dropdownColor;
//   final TextStyle? textStyle;
//
//   const LabeledDropdownField({
//     super.key,
//     required this.label,
//     required this.hint,
//     required this.items,
//     required this.value,
//     required this.onChanged,
//     required this.validator,
//     required this.decoration,
//     required this.dropdownColor,
//     this.textStyle,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: Theme.of(context).textTheme.labelMedium),
//         const SizedBox(height: 6),
//         CustomDropdownField(
//           hint: hint,
//           items: items,
//           value: value,
//           onChanged: onChanged,
//           validator: validator,
//           decoration: decoration,
//           dropdownColor: dropdownColor,
//           textStyle: textStyle,
//         ),
//       ],
//     );
//   }
// }
