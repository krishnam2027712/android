import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'login_page.dart';
import 'practice3.dart';
//import 'practice4.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyMoney App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/practice3': (context) => const Practice3(),
       // '/practice4': (context) => const Practice4(title: ''),
      },
    );
  }
}
