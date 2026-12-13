import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:adot_doctor/core/shared_preference.dart';

class FirebaseMessagingConfig {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  void initialState(BuildContext context) {
    requestPermission();
    gotToken();
    initInfo(context);
  }

  void requestPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  void gotToken() async {
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    print(fcmToken);

    if (fcmToken != null) {
      saveToken(fcmToken);
    } else {
      print('Failed to get FCM token');
    }
  }

  void saveToken(String token) async {
    String? existingToken = UserSimplePrefernce.getToken();
    if (existingToken != null) {
      // Save the token to Firestore or your backend
    }
  }

  void initInfo(BuildContext context) {
    const AndroidInitializationSettings androidInitialize =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitialize,
      // iOS: iosInitialize, // Uncomment and define iosInitialize if targeting iOS
    );

    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse:
          (NotificationResponse notificationResponse) async {
        final String? payload = notificationResponse.payload;
        if (payload != null) {
          print('notification payload: $payload');
        }
      },
    );

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print(message.data);
      if (message.notification != null) {
        String? title = message.notification!.title;
        String? body = message.notification!.body;

        if (title != null && body != null) {
          BigTextStyleInformation bigTextStyleInformation =
              BigTextStyleInformation(
            body,
            htmlFormatContent: true,
            contentTitle: title,
            htmlFormatContentTitle: true,
          );

          AndroidNotificationDetails androidNotificationDetails =
              AndroidNotificationDetails(
            'Adot',
            'Adot',
            importance: Importance.high,
            priority: Priority.high,
            styleInformation: bigTextStyleInformation,
          );

          NotificationDetails platformChannelSpecifics = NotificationDetails(
            android: androidNotificationDetails,
          );

          await flutterLocalNotificationsPlugin.show(
            0,
            title,
            body,
            platformChannelSpecifics,
            payload: 'item x',
          );
        }
      }
    });
  }
}
