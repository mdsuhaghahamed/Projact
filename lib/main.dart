import 'package:flutter/material.dart';

import 'Screen/WatchingReels_Screen/reelsScreen.dart';
import 'Screen/loginScreen/loginScreen.dart';
import 'package:second_projact/utils/Appicons/App_icons.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}