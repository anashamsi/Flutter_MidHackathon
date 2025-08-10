import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:midhackaton/firebase_options.dart';
import 'package:midhackaton/login.dart';
import 'package:midhackaton/mainMenu.dart';
import 'package:midhackaton/mainview.dart';
import 'package:midhackaton/singup.dart';
import 'package:midhackaton/splash.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
      
  }
}




  

