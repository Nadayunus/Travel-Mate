import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  static Future<String?> getToken() async{
    await FirebaseMessaging.instance.requestPermission();
    String? token=await FirebaseMessaging.instance.getToken();
    print('TOKEN : $token');
    return token;
  }
}