import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:coffee_app/pages/WelcomeScreen.dart';

void main() => runApp(ScreenUtilInit(
  designSize: Size(360,690),
  splitScreenMode: true,
  builder: (context, child) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: Color(0xFF212325),
    ),
    home: WelcomeScreen(),
  ),
));