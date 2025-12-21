import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:muslim_app/Core/Hive/Hiveinit.dart';
import 'package:muslim_app/Core/Hive/hive_constants.dart';
import 'package:muslim_app/Core/Notifications/FireBase/services/local_notification_service.dart';
import 'package:muslim_app/Core/Notifications/FireBase/services/push_notifications_service.dart';
import 'package:muslim_app/Core/Notifications/OneSignal/OneSignalNotification.dart';
import 'package:muslim_app/Core/utils/Theme/theme.dart';
import 'package:muslim_app/firebase_options.dart';
import 'package:muslim_app/views/welcome/UI/page/welcomeScreen.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // take the bigges time for method if method =5 and method2 =3 then it take => 5
  Future.wait(
      [LocalNotificationService.init(), PushNotificationsService.init()]);

  await Hive.initFlutter();
  // open box
  await Hive.openBox(HiveConstants.boxName);
  // initialize tasbih list in hive
  await initTasbihList();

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
