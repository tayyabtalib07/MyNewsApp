import 'package:flutter/material.dart';
import 'package:my_news_app/view/categories_screen.dart';
//import 'package:my_news_app/View/splash_screen.dart';
//import 'package:my_news_app/view/categories_screen.dart';
import 'package:my_news_app/view/home_screen.dart';
import 'package:my_news_app/view/splash_screen.dart';
//import 'package:my_news_app/view/news_details_screen.dart';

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
      //title: 'Flutter Demo',
      //theme: ThemeData(
      //colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      //  ),
      //Here I will use the Screen to be run
      home: SplashScreen(),
    );
  }
}
