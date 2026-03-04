import 'dart:ui';
import 'package:flutter/material.dart';

class Upper extends StatelessWidget {
  final double temp;
  const Upper({super.key, required this.temp});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  '$temp K',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                const Icon(Icons.cloud, size: 48),
                const SizedBox(height: 20),
                const Text("Clouds", style: TextStyle(fontSize: 20))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
