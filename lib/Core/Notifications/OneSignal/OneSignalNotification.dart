import 'package:muslim_app/Core/Notifications/FireBase/services/local_notification_service.dart';
import 'package:muslim_app/Core/constants/constants.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class Onesignalnotification {
  // OneSignal initialization
  static Future<void> init() async {
    OneSignal.Debug.setLogLevel(OSLogLevel.verbose);

    OneSignal.initialize(oneSignalAppId);

    OneSignal.Notifications.requestPermission(true);

    // Foreground handler
    OneSignal.Notifications.addForegroundWillDisplayListener((event) async {
      //  event.preventDefault(); // disable OneSignal default alert
      await showPopupFromOneSignal(event.notification);
    });
  }

  static Future<void> showPopupFromOneSignal(
    OSNotification notification,
  ) async {
    final title = notification.title;
    final body = notification.body;
    final image = notification.bigPicture;

    LocalNotificationService.showBasicNotificationFromOneSignal(
      title: title,
      body: body,
      imageUrl: image,
    );
  }
}
