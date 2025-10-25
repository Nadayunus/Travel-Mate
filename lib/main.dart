import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_app_demo/controller/auth_fire_cont.dart';
import 'package:travel_app_demo/controller/prof.dart';
import 'package:travel_app_demo/controller/search.dart';
import 'package:travel_app_demo/controller/traveller_contr.dart';
import 'package:travel_app_demo/firebase_options.dart';
import 'package:travel_app_demo/utils/keys.dart';
import 'package:travel_app_demo/utils/notification_utils.dart';
import 'package:travel_app_demo/view/splash.dart';
    final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // await dotenv.load(fileName:'.env');
  //   print(dotenv.env['SUPABASE_URL']);
  // }catch(e){
  //   print('error loading ....:$e');
  // }
  await Supabase.initialize(
    url: AppConfig.supabseUrl,
    anonKey: AppConfig.key,
  );

  NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('Notification permission granted');
  } else {
    print(' Notification permission denied');
  }
  await setupNotifications();

  // Remote config
  final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
  await remoteConfig.fetchAndActivate();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => TravelPostController()),
        ChangeNotifierProvider(create: (context) => AuthController()),
        ChangeNotifierProvider(create: (context) => ProfileController()),
        ChangeNotifierProvider(create: (context) => SearchsController())
      ],
      child: MyApp(remoteConfig: remoteConfig),
    )
  );
}

Future<void> setupNotifications() async {
  String? token = await FirebaseMessaging.instance.getToken();
  print(" TOKEN: $token");

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('Title: ${message.notification?.title}');
    print('Body: ${message.notification?.body}');

    final currentContext = navigatorKey.currentContext;
    if (currentContext != null) {
      NotificationUtils.showNotificationPopup(
        currentContext,
        message.notification?.title ?? 'New Update',
        message.notification?.body ?? 'You got a new message!',
      );
    }
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print('User tapped on the notification!');
  });
}


class MyApp extends StatelessWidget {
  final FirebaseRemoteConfig remoteConfig;
  const MyApp({super.key, required this.remoteConfig});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Splash(remoteConfig: remoteConfig),
    );
  }
}