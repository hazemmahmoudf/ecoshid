import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'custom_drop_down_field.dart';

class DeviceForm extends StatefulWidget {
  final void Function(String deviceName, String room, String category)? onSubmit;
  final GlobalKey<FormState>? formKey;

  const DeviceForm({super.key, this.onSubmit, this.formKey});

  @override
  State<DeviceForm> createState() => _DeviceFormState();
}

class _DeviceFormState extends State<DeviceForm> {
  late final GlobalKey<FormState> _formKey;
  final _deviceNameController = TextEditingController();

  final List<String> rooms = ['Living Room','Bedroom','Kitchen','Office','Kids Room'];
  final List<String> categories = ['Lights','Fridge','Smart TV','Thermostat','Camera'];

  String? selectedRoom;
  String? selectedCategory;

  final Color darkFill = const Color(0xFF121212);
  final Color labelColor = const Color(0xFFBDBDBD);
  final Color textColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _formKey = widget.formKey ?? GlobalKey<FormState>();
  }

  @override
  void dispose() {
    _deviceNameController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({required String hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: labelColor),
      fillColor: darkFill,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade700),
      ),
    );
  }

  /// طريقة للتحكم في الفورم من داخل أو من parent
  void submitForm() {
    if (_formKey.currentState!.validate()) {
      if (widget.onSubmit != null) {
        widget.onSubmit!(
          _deviceNameController.text.trim(),
          selectedRoom!,
          selectedCategory!,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Device name', style: AppTheme.darkTheme.textTheme.labelMedium),
          const SizedBox(height: 8),
          TextFormField(
            controller: _deviceNameController,
            style: TextStyle(color: textColor),
            decoration: _fieldDecoration(hint: 'ex. Living Room TV'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter device name' : null,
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
          const SizedBox(height: 16),
          Text('Select Category', style: AppTheme.darkTheme.textTheme.labelMedium),
          const SizedBox(height: 6),
          CustomDropdownField(
            hint: 'Category',
            items: categories,
            value: selectedCategory,
            onChanged: (val) => setState(() => selectedCategory = val),
            validator: (v) => v == null ? 'Please select a category' : null,
            dropdownColor: darkFill,
            decoration: _fieldDecoration(hint: 'Category'),
            textStyle: TextStyle(color: textColor),
          ),
        ],
      ),
    );
  }
}
