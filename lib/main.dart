import 'package:flutter/material.dart';
import 'package:registration/login.dart';
import 'package:registration/page2.dart';
import 'package:registration/registration.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of my application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
     
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/page2': (context) => const Page2(),
        '/registration': (context) => const REGISTRATION(),
        '/login': (context) => const LOGIN(),
      },
      home: const LOGIN(),
    );
  }
}
