 import 'package:flutter/material.dart';

void handleDeviceSubmit(String deviceName, String room, String category, BuildContext context) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Device Added: $deviceName in $room ($category)')),
      );
    }