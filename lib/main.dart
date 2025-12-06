import 'package:flutter/material.dart';
import 'package:routes/second_screen.dart';

import 'like.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: LikeScreen(), //الطريقة الاولى
      initialRoute: '/',
      routes: {
    '/': (context) =>  LikeScreen(),
    '/second': (context) => const SecondScreen(),
  },
    );
  }
}
