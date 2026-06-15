import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/weather/presentation/pages/home_page.dart';
import 'features/weather/presentation/provider/weather_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => WeatherProvider(),
      child: const SkyPulseWeather(),
    ),
  );
}

class SkyPulseWeather extends StatelessWidget {
  const SkyPulseWeather({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sky Pulse Weather',
      theme: ThemeData.dark(), // Re-apply your theme here if you have a custom AppTheme
      home: const HomePage(),
    );
  }
}