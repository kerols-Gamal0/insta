import 'package:flutter/material.dart';
import 'package:insta/features/home/home_screen.dart';

class AppRot extends StatelessWidget {
  const AppRot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
