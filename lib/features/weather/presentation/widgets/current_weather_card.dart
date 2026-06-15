import 'package:flutter/material.dart';

class CurrentWeather extends StatelessWidget {
  final String city;
  final String temperature;

  const CurrentWeather({
    super.key,
    required this.city,
    required this.temperature,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          temperature,
          style: const TextStyle(
            fontSize: 60,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          city,
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}