import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wisdom/splash%20and%20onboarding/onboarding.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {

@override
  void initState() {
    super.initState(); Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => OnboardingScreen())
      );
    }
    );
  }
@override
Widget build(BuildContext context) {


  return Scaffold(
    backgroundColor: Colors.tealAccent[100],
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('WISDOM',style: TextStyle(fontSize: 78,color: Colors.white),),
          Text("  & WELLNESS",style: TextStyle(fontSize: 33,color: Colors.white),)
        ]

      ),
    ),
  );
}
}
