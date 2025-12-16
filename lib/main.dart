import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:muslim_app/Core/Notifications/FireBase/services/local_notification_service.dart';
import 'package:muslim_app/Core/Notifications/FireBase/services/push_notifications_service.dart';
import 'package:muslim_app/Core/Notifications/OneSignal/OneSignalNotification.dart';
import 'package:muslim_app/Core/utils/Theme/theme.dart';
import 'package:muslim_app/firebase_options.dart';
import 'package:muslim_app/views/welcome/UI/page/welcomeScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // take the bigges time for method if method =5 and method2 =3 then it take => 5
  Future.wait(
      [LocalNotificationService.init(), PushNotificationsService.init()]);

  // runApp(DevicePreview(
  //   builder: (context) => const MyApp(),
  // ));
  runApp(const MyApp());

// Initialize OneSignal
  await Onesignalnotification.init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: WelcomeScreen(),
    );
  }
}
