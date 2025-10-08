// // import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationService {
//   // static final NotificationService notificationServiceInstance = NotificationService(); // Global Access

//   // Explicit Type that's why mentioned FirebaseMessaging else without it also works => Type Interface
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

//   final notificationsPlugin = FlutterLocalNotificationsPlugin();
//   final bool _isInitialized = false;
//   bool get isInitialized => _isInitialized;

//   // Method to get the FCM Device Token
//   Future<String?> getDeviceToken() async {
//     try {
//       // Get the FCM Token
//       String? token = await _firebaseMessaging.getToken();
//       print("FCM Token: $token");
//       return token; // Return the token for further use
//     } catch (e) {
//       print("Error fetching FCM token: $e");
//       return null;
//     }
//   }

//   // Requires teamID in Xcode for iOS - Will work only on Real Device (not-simulator)
//   Future<void> initFCM() async {
//     try {
//       // Request Firebase Permissions
//       await _firebaseMessaging.requestPermission();

//       // Get the FCM Token and print it
//       final String? fcmToken = await _firebaseMessaging.getToken();
//       // final String? fcmToken = await _firebaseMessaging.getAPNSToken();
//       if (fcmToken != null) {
//         debugPrint("FCM Token: $fcmToken");
//       } else {
//         debugPrint("Failed to retrieve FCM token.");
//       }

//       // When the app is in background and you click the notification and app opens
//       FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//         debugPrint("Message opened: ${message.notification?.title}");
//       });

//       // When the app is in Foreground
//       FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//         debugPrint(
//             "Message received in foreground: ${message.notification?.title}");
//       });

//       // When the app is in background or terminated
//       FirebaseMessaging.onBackgroundMessage((RemoteMessage message) async {
//         debugPrint(
//             "Message received in background: ${message.notification?.title}");
//       });
//     } catch (e) {
//       print("Error during FCM token retrieval: $e");
//     }
//   }

//   // Initialize Local Notifications
//   Future<void> initNotification() async {
//     if (_isInitialized) return; // prevent re-initialization

//     // prepare Android init settings
//     const initSettingsAndroid =
//         AndroidInitializationSettings("@mipmap/ic_launcher");

//     // prepare iOS init settings
//     const initSettingsIOS = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );

//     // init settings
//     const initSettings = InitializationSettings(
//       android: initSettingsAndroid,
//       iOS: initSettingsIOS,
//     );

//     // finally initialize the plugin
//     await notificationsPlugin.initialize(initSettings);
//   }

//   // Notifications Detail Setup
//   NotificationDetails notificationDetails() {
//     return const NotificationDetails(
//       android: AndroidNotificationDetails(
//         "daily_channel_id",
//         "Daily Notifications",
//         channelDescription: "Daily Notifications Channel",
//         priority: Priority.high,
//         importance: Importance.max,
//       ),
//       iOS: DarwinNotificationDetails(),
//     );
//   }

//   // Show Notification
//   Future<void> showNotification({
//     int id = 0,
//     String? title,
//     String? body,
//   }) async {
//     return notificationsPlugin.show(
//       id,
//       title,
//       body,
//       const NotificationDetails(),
//     );
//   }
// }
