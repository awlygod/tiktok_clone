import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tiktok/controllers/auth_controller.dart';
import 'package:tiktok/views/screens/auth/login_screen.dart';
import 'package:tiktok/views/screens/auth/signup_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';


import 'constants.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp().then((value){
    Get.put(AuthController());
  });
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TikTok',
      theme:ThemeData.dark().copyWith(
        scaffoldBackgroundColor: backgroundColor,
      ),
      // initialRoute: 'SignupScreen',
      // routes: {
      //   'login_screen':(context)=>LoginScreen(),
      //   'signup_screen':(context)=>SignupScreen(),
      //
      // },
      home:  LoginScreen(),
    //  LoginScreen(),
    //   SignupScreen(),
    );
  }
}