import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../constants/app_colors.dart';
class NotificationPermissionHelper {
  /// Check current notification permission status
  static Future<NotificationPermissionStatus> checkPermissionStatus() async {
    final status = await Permission.notification.status;

    if (status.isGranted) {
      return NotificationPermissionStatus.granted;
    } else if (status.isDenied) {
      return NotificationPermissionStatus.denied;
    } else if (status.isPermanentlyDenied) {
      return NotificationPermissionStatus.permanentlyDenied;
    } else {
      return NotificationPermissionStatus.notDetermined;
    }
  }

  /// Request notification permission
  static Future<NotificationPermissionStatus> requestPermission() async {
    final settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    switch (settings.authorizationStatus) {
      case AuthorizationStatus.authorized:
      case AuthorizationStatus.provisional:
        return NotificationPermissionStatus.granted;
      case AuthorizationStatus.denied:
        return NotificationPermissionStatus.denied;
      case AuthorizationStatus.notDetermined:
        return NotificationPermissionStatus.notDetermined;
    }
  }

  /// Show dialog to guide user to app settings
  static Future<void> showSettingsDialog(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.bgCardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Enable Notifications',
            style: TextStyle(
              color: AppColors.primaryTextColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'To receive notifications, please enable them in your device settings.\n\n'
            'Go to: Settings > Apps > Sportify > Notifications',
            style: TextStyle(color: AppColors.secondaryTextColor),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.secondaryTextColor),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await openAppSettings();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondaryColor,
              ),
              child: Text(
                'Open Settings',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}

enum NotificationPermissionStatus {
  granted,
  denied,
  permanentlyDenied,
  notDetermined,
}
