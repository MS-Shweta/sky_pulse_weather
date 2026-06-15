import 'package:flutter/material.dart';

class WeatherIconWidget extends StatelessWidget {
  final IconData icon;

  const WeatherIconWidget({
    super.key,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: 100,
      color: Colors.amber,
    );
  }
}