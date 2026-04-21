import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:animate_do/animate_do.dart';

class GardenScreen extends StatelessWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeInDown(
              child: const Text(
                "Your Eco-Garden",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            // Kukuha ng animation sa internet
            Lottie.network(
              'https://lottie.host/8046a6f3-8f0a-48a1-8d2a-899557348943/7S8W6v4fXv.json',
              height: 300,
            ),
            const SizedBox(height: 20),
            const Text(
              "Level 5: Sprout Master",
              style: TextStyle(color: Color(0xFF00E676)),
            ),
          ],
        ),
      ),
    );
  }
}
