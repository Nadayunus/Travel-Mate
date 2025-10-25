import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfig {
  final FirebaseRemoteConfig remoteConfig=FirebaseRemoteConfig.instance;
  Future<void> init()async{
    await remoteConfig.setDefaults({
      'allow_registration':true,
       'logout':false,
       'maintenance_message':'App is under maintenance',
       'min_password_length':6,
       'app_theme_color': 'black',
       'enable_likes':true,
    });
    await remoteConfig.fetchAndActivate();
   }
     bool get allowRegistration=> remoteConfig.getBool('allow_registration');
     bool get logout=> remoteConfig.getBool('logout');
     String get maintenanceMsg=> remoteConfig.getString('maintenance_message');
     int get minPasswordLength=> remoteConfig.getInt('min_password_length');
     bool get appTheme => remoteConfig.getBool('app_theme_color');
     bool get likes => remoteConfig.getBool('enable_likes');
}