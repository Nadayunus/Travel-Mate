import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:travel_app_demo/constants/image_const.dart';
import 'package:travel_app_demo/view/login.dart';

class Splash extends StatefulWidget {
  final FirebaseRemoteConfig remoteConfig;
  const Splash({super.key, required this.remoteConfig});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    splash();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image(image: NetworkImage(ImageList.splash),width: 220,height: 300,),
      ),
    );
  }
   void splash() async{
    await Future.delayed(Duration(seconds: 3));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
  }
}