import 'dart:developer';

import 'package:athah_growth/features/core/network/apiservices.dart';
import 'package:athah_growth/utils/mypreferences.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class NotificationService extends GetxService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  final ApiService _apiService = ApiService();

  ///--------------------------------------------------
  /// Initialize Firebase Messaging
  ///--------------------------------------------------
  Future<NotificationService> init() async {
    await _requestPermission();

    await _getAndUpdateToken();

    _listenTokenRefresh();

    _listenForegroundNotification();

    _listenBackgroundNotification();

    _listenNotificationClick();

    return this;
  }

  ///--------------------------------------------------
  /// Request Notification Permission
  ///--------------------------------------------------
  Future<void> _requestPermission() async {
    NotificationSettings settings =
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      announcement: false,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
    );

    log("Notification Permission : ${settings.authorizationStatus}");
  }

  ///--------------------------------------------------
  /// Get Initial Token
  ///--------------------------------------------------
  Future<void> _getAndUpdateToken() async {
    try {
      String? token = await _messaging.getToken();

      log("FCM TOKEN : $token");

      if (token != null) {
        await updateFCMToken(token);
      }
    } catch (e) {
      log(e.toString());
    }
  }

  ///--------------------------------------------------
  /// Listen Token Refresh
  ///--------------------------------------------------
  void _listenTokenRefresh() {
    FirebaseMessaging.instance.onTokenRefresh.listen(
          (token) async {
        log("Updated Token : $token");

        await updateFCMToken(token);
      },
    );
  }

  ///--------------------------------------------------
  /// Update Token API
  ///--------------------------------------------------
  Future<void> updateFCMToken(String token) async {
    try {
      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      if ((user['token'] ?? "").isEmpty) {
        log("User not logged in. Token not uploaded.");
        return;
      }

      await _apiService.updateFCMToken(
        token,
        Utils.getDeviceId().toString(),
        user['token'].toString(),
      );

      log("FCM Token Uploaded Successfully");
    } catch (e) {
      log(e.toString());
    }
  }

  ///--------------------------------------------------
  /// Foreground Notification
  ///--------------------------------------------------
  void _listenForegroundNotification() {
    FirebaseMessaging.onMessage.listen(
          (RemoteMessage message) {
        log("Foreground Notification");

        log("Title : ${message.notification?.title}");

        log("Body : ${message.notification?.body}");

        log("Data : ${message.data}");

        /// TODO
        /// Show local notification here if required.
      },
    );
  }

  ///--------------------------------------------------
  /// Notification Click (Background)
  ///--------------------------------------------------
  void _listenNotificationClick() {
    FirebaseMessaging.onMessageOpenedApp.listen(
          (RemoteMessage message) {
        log("Notification Clicked");

        log(message.data.toString());

        /// TODO
        /// Navigate according to notification data.
      },
    );
  }

  ///--------------------------------------------------
  /// Background / Terminated
  ///--------------------------------------------------
  void _listenBackgroundNotification() async {
    RemoteMessage? initialMessage =
    await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      log("Opened From Terminated State");

      log(initialMessage.data.toString());

      /// TODO
      /// Navigate according to notification data.
    }
  }
}