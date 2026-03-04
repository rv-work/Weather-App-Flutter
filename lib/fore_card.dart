import 'dart:ui';
import 'package:flutter/material.dart';

class ForeCard extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temp;

  const ForeCard({super.key, required this.icon, required this.temp, required this.time});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(time, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Icon(icon, size: 32),
                const SizedBox(height: 8),
                Text(temp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
