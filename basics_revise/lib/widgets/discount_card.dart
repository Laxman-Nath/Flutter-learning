import 'package:basics_revise/utils/ColorUtils.dart';
import 'package:flutter/material.dart';

class DiscountCard extends StatelessWidget {
  final String placeName;
  final String discount;
  const DiscountCard({super.key,required this.placeName,this.discount=''});

  @override
  Widget build(BuildContext context) {
        return Container(
      height: 40,
      width: 100,
      decoration: BoxDecoration(
        color: getRandomColor(),
        border: Border.all(color: Colors.black, width: 1.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Center(child: Text('$placeName $discount')),
      ),
    );
  }
}