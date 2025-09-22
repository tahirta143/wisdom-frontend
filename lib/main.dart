// import 'package:flutter/material.dart';
// import 'package:wisdom/payment/payment.dart';
// import 'package:wisdom/payment/subscruption.dart';
// import 'package:wisdom/splash%20and%20onboarding/onboarding.dart';
// import 'package:device_preview/device_preview.dart';
// import 'package:wisdom/splash%20and%20onboarding/splash.dart';
//
// void main() => runApp(
//   DevicePreview(
//     // enabled: !kReleaseMode,
//     builder: (context) => MyApp(), // Wrap your app
//   ),
// );
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'splash',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: splash()
//     );
//   }
// }
//

import 'package:flutter/material.dart';
import 'package:wisdom/bottomnav/calender.dart';
import 'package:wisdom/splash%20and%20onboarding/splash.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dark Theme Toggle',
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.red,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepOrange,
      ),
      home: splash()
    );
  }
}
