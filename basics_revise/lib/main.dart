import 'package:basics_revise/views/home_screen.dart';
import 'package:basics_revise/views/login_screen.dart';
import 'package:basics_revise/views/profile_screen.dart';
import 'package:basics_revise/views/register_screen.dart';
import 'package:basics_revise/views/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({Key? key}): super(key: key);
  @override
  Widget build(BuildContext context){
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(),
    );
  }
}