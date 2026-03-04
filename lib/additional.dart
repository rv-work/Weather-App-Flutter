import 'package:flutter/material.dart';
import 'package:weather_app/additional_part.dart';

class Additional extends StatelessWidget {
  final int humidity;
  final double windSpeed;
  final int pressure;

  const Additional({super.key, required this.humidity, required this.windSpeed, required this.pressure});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Additional Information',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AdditionalPart(label: 'Humidity', icon: Icons.water_drop, value: '$humidity%'),
            AdditionalPart(label: 'Wind', icon: Icons.wind_power, value: '$windSpeed m/s'),
            AdditionalPart(label: 'Pressure', icon: Icons.speed, value: '$pressure hPa'),
          ],
        ),
      ],
    );
  }
}
