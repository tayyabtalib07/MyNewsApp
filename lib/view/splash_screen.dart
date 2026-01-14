import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_news_app/Constants/AppColors.dart';
import 'package:my_news_app/View/home_screen.dart';
import 'package:my_news_app/View/news_details_screen.dart';
import 'package:my_news_app/models/categories_news_models.dart';
import 'package:my_news_app/view/categories_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(newsSource: "cnn")),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 1;
    final width = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      backgroundColor: backGroundColor,
      body: Container(
        child: Column(
          children: [
            Image.asset(
              'Images/splash_pic.jpg',
              fit: BoxFit.cover,
              width: width * 1.0,
              height: height * 0.8,
            ),
            SizedBox(height: height * 0.04),
            Text(
              'Top Headlines',
              style: GoogleFonts.anton(
                letterSpacing: .6,
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: height * 0.04),
            SpinKitChasingDots(color: Colors.blue, size: 40),
          ],
        ),
      ),
    );
  }
}
