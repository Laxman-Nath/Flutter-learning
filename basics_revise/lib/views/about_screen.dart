import 'package:basics_revise/views/home_screen.dart';
import 'package:basics_revise/views/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Text("About Screen"),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => Get.to(() => ProfileScreen()),
              child: const Text("Profile"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => Get.offAll(() => HomeScreen()),
              child: const Text("Home"),
            ),
          ],
        ),
      ),
    );
  }
}