import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/swipe_screen.dart';

void main() {
  runApp(const GetXApp());
}

class GetXApp extends StatelessWidget {
  const GetXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: SwipeScreen(),
    );
  }
}