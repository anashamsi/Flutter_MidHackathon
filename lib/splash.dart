import 'dart:async';

import 'package:flutter/material.dart';
import 'package:midhackaton/login.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
      void initState() {
        super.initState();
        Timer(
          Duration(seconds: 3), 
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()), 
          ),
        );
      }
      @override
      void dispose() {
        
        super.dispose();
      }

      @override
      Widget build(BuildContext context) {
     return Scaffold(
      body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xff662AB2),
                const Color.fromARGB(255, 210, 41, 240),
              ],
              // Removed the third stop since only two colors are used
              stops: [0.0, 1.0],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: 80,
                child: Image.asset('assets/images/logo.png', fit: BoxFit.cover,),
              ),
              Center(
                child: Text(
                            "Asaan Money",
                            style: TextStyle(
                              fontSize: 50,
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                            ),
                          ),
              ),
            ],
          )
      )
      );
    
  }
}