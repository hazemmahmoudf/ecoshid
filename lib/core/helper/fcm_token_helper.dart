// ignore_for_file: avoid_print

import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../feature/notification/data/models/register_token_request_body.dart';
import '../../feature/notification/data/repos/notification_repo.dart';
import '../../feature/profile/data/repos/profile_repo.dart';
import '../di/dependency_injection.dart';
import '../networking/api_result.dart';

class FcmTokenHelper {
  static Future<void> registerFcmToken() async {
    try {
      // Get FCM token (works whether permission granted or denied)
      final fcmToken = await FirebaseMessaging.instance.getToken();

      if (fcmToken != null) {
        // Determine platform
        final platform = Platform.isAndroid ? 'android' : 'ios';

        // Create request
        final request = RegisterTokenRequestBody(
          token: fcmToken,
          platform: platform,
        );

        // Send to backend
        final notificationRepo = getIt<NotificationRepo>();
        final result = await notificationRepo.registerToken(request);

        result.when(
          success: (response) {
            print('✅ FCM token registered successfully: $fcmToken');
          },
          failure: (error) {
            print(
              '❌ Failed to register FCM token: ${error.apiErrorModel.message}',
            );
          },
        );
      } else {
        print('⚠️ FCM token is null');
      }
    } catch (e) {
      print('❌ Error getting/registering FCM token: $e');
    }
  }

  /// Check OS notification permission and sync with backend
  static Future<void> syncNotificationStateWithBackend() async {
    try {
      // Check if user has granted OS-level notification permission
      final settings = await FirebaseMessaging.instance
          .getNotificationSettings();

      final hasPermission =
          settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      // Get current backend state
      final profileRepo = getIt<ProfileRepo>();
      final profileResult = await profileRepo.getProfile();

      await profileResult.when(
        success: (profile) async {
          final backendEnabled =
              profile.data?.notificationEnabled ??
              false; // Backend default is false

          // Backend default is FALSE
          // Only enable backend if user granted OS permission
          if (hasPermission && !backendEnabled) {
            print(
              '🔄 User granted permission - enabling notifications on backend...',
            );
            final toggleResult = await profileRepo.toggleNotifications();

            await toggleResult.when(
              success: (response) async {
                print(
                  '✅ Notifications enabled on backend to match OS permission',
                );
                // Update SharedPreferences cache immediately
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('notificationEnabled', true);
                print('✅ Cache updated: notificationEnabled = true');

                // Force reload profile from backend to get the updated state
                await Future.delayed(
                  Duration(milliseconds: 500),
                ); // Small delay for backend to process
                final profileResult = await profileRepo.getProfile();
                await profileResult.when(
                  success: (profile) async {
                    final updatedState =
                        profile.data?.notificationEnabled ?? true;
                    await prefs.setBool('notificationEnabled', updatedState);
                    print(
                      '✅ Profile reloaded: notificationEnabled = $updatedState',
                    );
                  },
                  failure: (error) {
                    print('⚠️ Failed to reload profile after sync');
                  },
                );
              },
              failure: (error) {
                print(
                  '❌ Failed to enable notifications on backend: ${error.apiErrorModel.message}',
                );
              },
            );
          }
          // If !hasPermission, backend stays false (default) - no action needed
        },
        failure: (error) {
          print(
            '❌ Failed to get profile for notification sync: ${error.apiErrorModel.message}',
          );
        },
      );
    } catch (e) {
      print('❌ Error syncing notification state: $e');
    }
  }
}
