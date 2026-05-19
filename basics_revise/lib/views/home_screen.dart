import 'package:basics_revise/views/about_screen.dart';
import 'package:basics_revise/views/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),),
      body: SafeArea(
        child: Column(
          children: [
            const Text("Home Screen"),
            const SizedBox(height: 10,),
            ElevatedButton(onPressed: () => Get.to(() => ProfileScreen()), child: Text("Profile ")),
            const SizedBox(height: 10,),
            ElevatedButton(onPressed: () => Get.to(() => AboutScreen()), child: Text("About ")),
          ],
        ),
      ),
    );
  }
}