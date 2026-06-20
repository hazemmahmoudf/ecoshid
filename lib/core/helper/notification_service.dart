// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../feature/notification/data/models/register_token_request_body.dart';
import '../../feature/notification/data/repos/notification_repo.dart';
import '../di/dependency_injection.dart';
import '../networking/api_result.dart';

// Background message handler (must be top-level function)
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background messages
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  String? _fcmToken;
  Function(RemoteMessage)? _onMessageTapped;
  Function()? _onNewNotification;
  bool _isInitialized = false;

  // Initialize the notification service
  Future<void> initialize({
    Function(RemoteMessage)? onMessageTapped,
    Function()? onNewNotification,
  }) async {
    if (_isInitialized) {
      return;
    }

    try {
      _onMessageTapped = onMessageTapped;
      _onNewNotification = onNewNotification;

      // Register background handler
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      // Initialize local notifications (without permissions)
      await _initializeLocalNotifications();

      // Setup message handlers
      _setupMessageHandlers();

      // Listen to token refresh
      _listenToTokenRefresh();

      _isInitialized = true;
    } catch (e) {
      // Error initializing notification service
    }
  }

  // Request permissions and register token (call after login/signup)
  Future<void> requestPermissionsAndRegisterToken() async {
    try {
      print('📱 Requesting notification permissions...');

      // Request FCM permission
      final permissionGranted = await _requestPermission();

      if (permissionGranted) {
        print('✅ Permissions granted, registering FCM token...');
        // Get and register token with backend
        await getAndRegisterToken();
        print('✅ FCM token registered successfully');

        // Save notification enabled status to SharedPreferences
        try {
          final prefs = await _getSharedPreferences();
          await prefs.setBool('notificationEnabled', true);
          print('💾 Saved notificationEnabled = true to SharedPreferences');
        } catch (e) {
          print('⚠️ Failed to save notification status to cache: $e');
        }
      } else {
        print('⚠️ Notification permissions denied by user');
      }
    } catch (e) {
      print('❌ Error requesting permissions: $e');
    }
  }

  Future<SharedPreferences> _getSharedPreferences() async {
    return await SharedPreferences.getInstance();
  }

  // Initialize local notifications
  Future<void> _initializeLocalNotifications() async {
    try {
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _localNotifications.initialize(
        settings: initSettings,
        onDidReceiveNotificationResponse: (details) {
          if (details.payload != null) {
            _handleNotificationTap(details.payload!);
          }
        },
      );

      // Request notification permission for Android 13+ (API 33+)
      if (Platform.isAndroid) {
        final androidImpl = _localNotifications
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

        if (androidImpl != null) {
          // Create notification channel for Android with highest importance
          const androidChannel = AndroidNotificationChannel(
            'sportify_channel',
            'Sportify Notifications',
            description: 'Notifications for bookings and updates',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
            enableLights: true,
            showBadge: true,
            ledColor: Color(0xFF6C63FF),
          );

          await androidImpl.createNotificationChannel(androidChannel);
        }
      }
    } catch (e) {
      // Error initializing local notifications
    }
  }

  // Request Android notification permissions (call after login/signup)
  Future<void> _requestAndroidPermissions() async {
    if (Platform.isAndroid) {
      print('🤖 Requesting Android notification permissions...');
      final androidImpl = _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

      if (androidImpl != null) {
        // Request notification permission
        final notifGranted = await androidImpl.requestNotificationsPermission();
        print('🔔 Android notification permission: $notifGranted');

        // Request exact alarms permission (Android 12+)
        final alarmsGranted = await androidImpl.requestExactAlarmsPermission();
        print('⏰ Android exact alarms permission: $alarmsGranted');
      }
    }
  }

  // Request notification permission
  Future<bool> _requestPermission() async {
    try {
      print('🔐 Requesting FCM permissions...');

      final settings = await _fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
        criticalAlert: false,
        announcement: false,
      );

      print('📋 FCM Permission status: ${settings.authorizationStatus}');

      final isAuthorized =
          settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      if (isAuthorized) {
        print('✅ FCM permissions granted');
        // Also request Android-specific permissions
        await _requestAndroidPermissions();
      } else {
        print('❌ FCM permissions denied');
      }

      return isAuthorized;
    } catch (e) {
      print('❌ Error requesting FCM permission: $e');
      return false;
    }
  }

  // Get FCM token and register with backend
  Future<void> getAndRegisterToken() async {
    try {
      print('🔑 Getting FCM token...');
      _fcmToken = await _fcm.getToken();
      if (_fcmToken != null) {
        print('🔑 FCM Token obtained: ${_fcmToken!.substring(0, 20)}...');
        await _registerTokenWithBackend(_fcmToken!);
      } else {
        print('⚠️ Failed to get FCM token');
      }
    } catch (e) {
      print('❌ Error getting FCM token: $e');
    }
  }

  // Register token with backend
  Future<void> _registerTokenWithBackend(String token) async {
    try {
      String platform = 'web';
      if (Platform.isAndroid) {
        platform = 'android';
      } else if (Platform.isIOS) {
        platform = 'ios';
      }

      print('📤 Registering token with backend (platform: $platform)...');

      final repo = getIt<NotificationRepo>();
      final request = RegisterTokenRequestBody(
        token: token,
        platform: platform,
      );

      final result = await repo.registerToken(request);

      result.when(
        success: (data) {
          print('✅ Token registered with backend successfully!');
          print('💬 Backend response: ${data.message}');
        },
        failure: (error) {
          print('❌ Failed to register token with backend');
          print('❌ Error: ${error.apiErrorModel.message}');
        },
      );
    } catch (e) {
      print('❌ Error registering token with backend: $e');
    }
  }

  // Setup message handlers
  void _setupMessageHandlers() {
    // Handle notification when app is terminated
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        _handleMessage(message);
      }
    });

    // Handle notification when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _handleMessage(message);
    });

    // Handle notification when app is in foreground
    FirebaseMessaging.onMessage.listen((message) {
      // Backend sends notification field for system display
      // and data field for custom payload (type, courtId, bookingId, etc.)
      final String title = message.notification?.title ?? 'Sportify';
      final String body =
          message.notification?.body ?? 'You have a new notification';
      final String notificationId =
          message.data['notificationId'] ?? message.data['_id'] ?? '';

      // Show local notification when app is in foreground
      // (Firebase only shows notification automatically in background)
      showInstantNotification(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: title,
        body: body,
        payload: notificationId,
      );

      // Trigger callback to refresh notification list
      if (_onNewNotification != null) {
        _onNewNotification!();
      }
    });
  }

  // Handle message tap/open
  void _handleMessage(RemoteMessage message) {
    // Trigger callback to refresh notification list
    if (_onNewNotification != null) {
      _onNewNotification!();
    }

    if (_onMessageTapped != null) {
      _onMessageTapped!(message);
    }
  }

  // Handle notification tap from local notification
  void _handleNotificationTap(String payload) {
    // Navigate based on payload
    if (_onMessageTapped != null) {
      // Create a mock RemoteMessage for navigation
      _onMessageTapped!(
        RemoteMessage(messageId: payload, data: {'notificationId': payload}),
      );
    }
  }

  // ==================== INSTANT NOTIFICATION ====================
  Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
    String payload = "instant_notification",
  }) async {
    try {
      const androidDetails = AndroidNotificationDetails(
        'Echoshid_channel',
        'Echoshid Notifications',
        channelDescription: 'Notifications for Echoshid app',
        importance: Importance.max,
        priority: Priority.max,
        showWhen: true,
        icon: '@drawable/ic_launcher',
        color: Color.fromARGB(255, 26, 112, 23),
        playSound: true,
        enableVibration: true,
        fullScreenIntent: true,
        category: AndroidNotificationCategory.message,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'default',
      );

      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _localNotifications.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: notificationDetails,
        payload: payload,
      );
    } catch (e) {
      // Error showing notification
    }
  }

  // Listen to token refresh
  void _listenToTokenRefresh() {
    _fcm.onTokenRefresh.listen((newToken) {
      _fcmToken = newToken;
      _registerTokenWithBackend(newToken);
    });
  }

  // Get current FCM token
  String? get fcmToken => _fcmToken;
}
