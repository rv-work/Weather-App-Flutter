import 'package:flutter/material.dart';
import 'fore_card.dart';

class Forecast extends StatelessWidget {
  const Forecast({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weather Forecast',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ForeCard(time: "09:00", icon: Icons.cloud, temp: "300.01"),
              ForeCard(time: "12:00", icon: Icons.sunny, temp: "302.15"),
              ForeCard(time: "03:00", icon: Icons.sunny_snowing, temp: "299.85"),
              ForeCard(time: "06:00", icon: Icons.nightlight, temp: "295.30"),
            ],
          ),
        ),
      ],
    );
  }
}
