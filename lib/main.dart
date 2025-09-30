import 'package:flutter/material.dart';
import 'package:instagrame_ui/screens/myBottumNav.dart';
import 'package:instagrame_ui/screens/splash_screen.dart';




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram UI',
      // theme: ThemeData.dark()
      home: SplashScreen(),
    );
  }
}
