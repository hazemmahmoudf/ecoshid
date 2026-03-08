// import 'package:flutter/material.dart';
//
// class LabeledTextField extends StatelessWidget {
//   final String label;
//   final TextEditingController controller;
//   final String hint;
//   final String? Function(String?)? validator;
//   final InputDecoration decoration;
//   final TextStyle? textStyle;
//
//   const LabeledTextField({
//     super.key,
//     required this.label,
//     required this.controller,
//     required this.hint,
//     required this.decoration,
//     this.validator,
//     this.textStyle,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: Theme.of(context).textTheme.labelMedium),
//         const SizedBox(height: 8),
//         TextFormField(
//           controller: controller,
//           style: textStyle,
//           decoration: decoration,
//           validator: validator,
//         ),
//       ],
//     );
//   }
// }
