import 'package:basics_revise/utils/ColorUtils.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class CityCard extends StatelessWidget {
  final String cityName;

  const CityCard({
    super.key,
    required this.cityName,
  });



  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: getRandomColor(),
        border: Border.all(color: Colors.black, width: 1.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(child: Text(cityName)),
      ),
    );
  }
}
