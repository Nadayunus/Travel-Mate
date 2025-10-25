// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:firebase_remote_config/firebase_remote_config.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:travel_app_demo/controller/auth_fire_cont.dart';
// import 'package:travel_app_demo/controller/prof.dart';
// import 'package:travel_app_demo/controller/search.dart';
// import 'package:travel_app_demo/controller/traveller_contr.dart';
// import 'package:travel_app_demo/firebase_options.dart';
// import 'package:travel_app_demo/view/splash.dart';

// void main()async{
//   WidgetsFlutterBinding.ensureInitialized();
//   // try{
//   // //Load
//   // await dotenv.load(fileName:'.env');
//   //   print(dotenv.env['SUPABASE_URL']);
//   // }catch(e){
//   //   print('error loading ....:$e');
//   // }
//   //Initialize
//   await Supabase.initialize(
//         url: 'https://vksgicuigftdssneiytc.supabase.co',
//         anonKey:'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZrc2dpY3VpZ2Z0ZHNzbmVpeXRjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA2OTk0OTAsImV4cCI6MjA3NjI3NTQ5MH0.vpBbDByoKWOJH1piTlBHI6MQ1r8ug5L7YhiN2mZpwfw',
//       );
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//     print('🎉 NOTIFICATION RECEIVED!');
//     print('Title: ${message.notification?.title}');
//     print('Body: ${message.notification?.body}');
//   });
//   final FirebaseRemoteConfig remoteConfig=FirebaseRemoteConfig.instance;
//   await remoteConfig.fetchAndActivate();
//   runApp(
//     // ChangeNotifierProvider(
//     //   create: (context) => TravelPostController(),
//     //   child: MyApp(remoteConfig: remoteConfig),
//     // ),
//     MultiProvider(providers: [
//       ChangeNotifierProvider(create: (context)=>TravelPostController()),
//       ChangeNotifierProvider(create: (context)=>AuthController()),
//       ChangeNotifierProvider(create: (context)=>ProfileController()),
//       ChangeNotifierProvider(create: (context)=>SearchsController())
//     ],
//     child: MyApp(remoteConfig: remoteConfig),)
//   );
// }
// class MyApp extends StatelessWidget {
//    final FirebaseRemoteConfig remoteConfig;
//   const MyApp({super.key, required this.remoteConfig});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark(),
//       home:Splash(remoteConfig: remoteConfig,) ,
//       // home: Login(),
//     );
//   }
// }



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
import 'package:travel_app_demo/view/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase ONLY ONCE
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://vksgicuigftdssneiytc.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZrc2dpY3VpZ2Z0ZHNzbmVpeXRjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA2OTk0OTAsImV4cCI6MjA3NjI3NTQ5MH0.vpBbDByoKWOJH1piTlBHI6MQ1r8ug5L7YhiN2mZpwfw',
  );

  // Setup notifications
  await _setupNotifications();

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

// ADD THIS FUNCTION
Future<void> _setupNotifications() async {
  // Get token
  String? token = await FirebaseMessaging.instance.getToken();
  print("📱 TOKEN: $token");

  // Listen for notifications when app is OPEN
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('🎉 NOTIFICATION RECEIVED WHILE APP IS OPEN!');
    print('Title: ${message.notification?.title}');
    print('Body: ${message.notification?.body}');
  });

  // Listen for when user taps on notification
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print('👆 USER TAPPED ON NOTIFICATION!');
    print('Title: ${message.notification?.title}');
  });
}

class MyApp extends StatelessWidget {
  final FirebaseRemoteConfig remoteConfig;
  const MyApp({super.key, required this.remoteConfig});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Splash(remoteConfig: remoteConfig),
    );
  }
}