import 'package:flutter/material.dart';

class CountryCard extends StatelessWidget {
  final String countryName;
  final String visitDate;
  final String duration;
  const CountryCard({super.key, required this.countryName, required this.visitDate, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color:Colors.white,
        border: Border.all(color: Colors.black, width: 1.2),
        borderRadius: BorderRadius.circular(10),
      ),
      height: 50,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(countryName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),),
              Text(visitDate, style: const TextStyle(fontSize: 10),),
            ],
          ),
          Column(
            children: [
              Text(duration, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),),
          ])
        ],
      ),
      );
  }
}