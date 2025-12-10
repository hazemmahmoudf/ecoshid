import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

import 'custom_drop_down_field.dart';

class DeviceForm extends StatefulWidget {
  const DeviceForm({super.key});

  @override
  State<DeviceForm> createState() => _DeviceFormState();
}

class _DeviceFormState extends State<DeviceForm> {
  final _formKey = GlobalKey<FormState>();
  final _deviceNameController = TextEditingController();

  final List<String> rooms = [
    'Living Room',
    'Bedroom',
    'Kitchen',
    'Office',
    'Kids Room',
  ];

final List<String> categories = [
    'Lights',
    'Fridge',
    'Smart TV',
    'Thermostat',
    'Camera',
  ];

  String? selectedRoom;
  String? selectedCategory;

  final Color darkFill = const Color(0xFF121212);
  final Color borderColor = const Color(0xFF2A2A2A);
  final Color labelColor = const Color(0xFFBDBDBD);
  final Color textColor = Colors.white;

  @override
  void dispose() {
    _deviceNameController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({required String hint, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: labelColor),
      fillColor: darkFill,
      filled: true,
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label
          Text('Device name', style: AppTheme.darkTheme.textTheme.labelMedium),
          const SizedBox(height: 8),
          // TextField
          TextFormField(
            controller: _deviceNameController,
            style: TextStyle(color: textColor),
            decoration: _fieldDecoration(hint: 'ex. Living Room TV'),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Please enter device name';
              return null;
            },
          ),
          const SizedBox(height: 16),
          Text('Select Room', style: AppTheme.darkTheme.textTheme.labelMedium),
          const SizedBox(height: 6),
          CustomDropdownField(
            hint: 'Room',
            items: rooms,
            value: selectedRoom,
            onChanged: (val) => setState(() => selectedRoom = val),
            validator: (v) => v == null ? 'Please select a room' : null,
            dropdownColor: darkFill,
            decoration: _fieldDecoration(hint: 'Room'),
            textStyle: TextStyle(color: textColor),
          ),
          const SizedBox(height: 20),
          Text('Select Category', style: AppTheme.darkTheme.textTheme.labelMedium),
          const SizedBox(height: 6),
          CustomDropdownField(
            hint: 'Category',
            items: categories,
            value: selectedCategory,
            onChanged: (val) => setState(() => selectedCategory = val),
            validator: (v) => v == null ? 'Please select a room' : null,
            dropdownColor: darkFill,
            decoration: _fieldDecoration(hint: 'Room'),
            textStyle: TextStyle(color: textColor),
          ),
        ],
      ),
    );
  }
}
