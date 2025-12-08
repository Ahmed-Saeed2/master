import 'package:flutter/material.dart';

import 'SignInScreen.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نظام تسجيل الدخول',
      theme: ThemeData(
        primarySwatch: Colors.blue,

      ),
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
      home: const SignInScreen(),



    );
  }
}