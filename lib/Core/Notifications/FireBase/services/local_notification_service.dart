import 'dart:async';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class LocalNotificationService {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static StreamController<NotificationResponse> streamController =
      StreamController();
  static onTap(NotificationResponse notificationResponse) {
    // log(notificationResponse.id!.toString());
    // log(notificationResponse.payload!.toString());
    streamController.add(notificationResponse);
    // Navigator.push(context, route);
  }

  static Future init() async {
    InitializationSettings settings = const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    flutterLocalNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: onTap,
      onDidReceiveBackgroundNotificationResponse: onTap,
    );
  }

  static Future<void> showBasicNotification(RemoteMessage message) async {
    final String? imageUrl = message.notification?.android?.imageUrl;

    BigPictureStyleInformation? bigPictureStyleInformation;

    if (imageUrl != null && imageUrl.isNotEmpty) {
      final Uri? uri = Uri.tryParse(imageUrl);

      if (uri != null && uri.hasScheme) {
        final http.Response image = await http.get(uri);

        bigPictureStyleInformation = BigPictureStyleInformation(
          ByteArrayAndroidBitmap.fromBase64String(
            base64Encode(image.bodyBytes),
          ),
          largeIcon: ByteArrayAndroidBitmap.fromBase64String(
            base64Encode(image.bodyBytes),
          ),
        );
      }
    }

    AndroidNotificationDetails android = AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      importance: Importance.max,
      priority: Priority.high,
      styleInformation: bigPictureStyleInformation,
    );

    NotificationDetails details = NotificationDetails(android: android);

    await flutterLocalNotificationsPlugin.show(
      0,
      message.notification?.title ?? '',
      message.notification?.body ?? '',
      details,
    );
  }

  // ADD THIS NEW FUNCTION
  static Future<void> showBasicNotificationFromOneSignal({
    required String? title,
    required String? body,
    String? imageUrl,
  }) async {
    BigPictureStyleInformation? bigPic;

    if (imageUrl != null && imageUrl.isNotEmpty) {
      final http.Response image = await http.get(Uri.parse(imageUrl));
      bigPic = BigPictureStyleInformation(
        ByteArrayAndroidBitmap.fromBase64String(base64Encode(image.bodyBytes)),
        largeIcon: ByteArrayAndroidBitmap.fromBase64String(
          base64Encode(image.bodyBytes),
        ),
      );
    }

    AndroidNotificationDetails android = AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      importance: Importance.max,
      priority: Priority.high,
      styleInformation: bigPic,
    );

    NotificationDetails details = NotificationDetails(android: android);

    await flutterLocalNotificationsPlugin.show(
      1,
      title,
      body,
      details,
    );
  }

  static void cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }

// showSchduledNotification
  static void showSchduledNotification({
    required int id,
    required String title,
    required String body,
    required TimeOfDay time,
  }) async {
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'azkar_channel',
      'Azkar Notifications',
      importance: Importance.max,
      priority: Priority.high,
    );
    NotificationDetails details = const NotificationDetails(
      android: android,
    );
    AndroidScheduleMode androidScheduleMode = AndroidScheduleMode.alarmClock;

    // need to get time and location of device
    tz.initializeTimeZones();
    final now = DateTime.now();

    await flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        title,
        body,

        // send notification after 10 seconds to click
        // tz.TZDateTime.now(tz.local).add(const Duration(seconds: 10)),
        tz.TZDateTime(
            tz.local, now.year, now.month, now.day, time.hour, time.minute),
        details,
        payload: "Payload Data",
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        androidScheduleMode: androidScheduleMode,
        matchDateTimeComponents: DateTimeComponents.time);
  }
}
