import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final int count;
  final String title;
  const StatCard({super.key, required this.count, required this.title});

  @override
  Widget build(BuildContext context) {
    return  Column(
        children: [
           Text(
            count.toString(),
            style: const TextStyle(fontSize: 13,fontWeight: FontWeight.w600),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w400),
          ),
         
        ],
      );
  }
}
