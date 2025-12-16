import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:muslim_app/Core/Notifications/FireBase/services/local_notification_service.dart';

class PushNotificationsService {
  // take object from  FirebaseMessaging
  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static Future init() async {
    // request for Permission
    await messaging.requestPermission();

    // get token from devise and send it to backend
    String? token = await messaging.getToken();

    sendTokenToServer(token ?? "null token");

    // print notification token on terminal
    log(token ?? "null token");

    // for background notification  , take a function as prameter
    // this work in background or  killed
    FirebaseMessaging.onBackgroundMessage(handelBackGroundMessage);

    // this for foreground notifications
    handleForeGroundMessage();

    // to make topic (group for more than one user)
    // messaging.subscribeToTopic("all").then((value) {
    //   log("sub to all");
    // });

    // when logout from topic we use
    //messaging.unsubscribeFromTopic("all");
  }

  // for background notification or killed notifications
  static Future<void> handelBackGroundMessage(RemoteMessage message) async {
    //   await Firebase.initializeApp();
    // to apper popup like forground

    // show notification in background / terminated
    LocalNotificationService.showBasicNotification(message);

    log(message.notification?.title ?? "null title");
    log(message.notification?.body ?? "null body");
  }

// this for foreground notifications
  static void handleForeGroundMessage() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // it not handle it to apper in notification bar so we use local notification
      //  print("FOREGROUND MESSAGE: ${message.notification?.title}");
      // show local notification
      LocalNotificationService.showBasicNotification(message);
    });
  }

  static void sendTokenToServer(String token) {
    // option one => to send token Api
    // option tow => to send token firbase
  }
}
