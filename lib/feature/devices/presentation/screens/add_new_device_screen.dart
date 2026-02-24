import 'package:flutter/material.dart';
import '../widgets/add_new_device_body.dart';

class AddNewDeviceScreen extends StatelessWidget {
  final String? id;
  const AddNewDeviceScreen({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return AddNewDeviceBody(id: id,key: ValueKey(id ?? 'new'),);
  }
}
