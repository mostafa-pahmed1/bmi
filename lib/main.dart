import 'package:bmi/core/constant/const.dart';
import 'package:bmi/screens/home_screen.dart';
import 'package:bmi/screens/result_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  
      routes: {
        Constants.home: (context) => const HomeScreen(),
        Constants.result: (context) => const ResultScreen(),
      },
      home: HomeScreen(),
    );
  }
}
