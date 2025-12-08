import 'package:flutter/material.dart';
import 'package:master/About.dart';
import 'package:master/LoginPage.dart';
import 'package:master/MobileProducts.dart';

import 'ElectronicProducts.dart';
import 'EmployeePage.dart';
import 'IndexPage.dart';
import 'employeePage2.dart';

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
      initialRoute: '/IndexPage',
      routes: {
        '/IndexPage': (context) => const IndexPage(),
        '/LoginPage': (context) => const LoginPage(),
        '/EmployeePage': (context) => const EmployeePage(),
        '/employeePage2':(context) => const employeePage2(),
        '/About': (context) => const About(),
        '/MobileProducts': (context) => const MobileProducts(),
        '/ElectronicProducts':(context) => const ElectronicProducts(),

      },

    );
  }
}

