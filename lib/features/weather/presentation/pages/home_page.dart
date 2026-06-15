import '../../../location/location_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/weather_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController cityController =
      TextEditingController(text: "Surat");
  final LocationService locationService = LocationService();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WeatherProvider>(
        context,
        listen: false,
      ).fetchWeather("Surat");
    });
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  IconData getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case "clouds":
        return Icons.cloud;
      case "rain":
        return Icons.water_drop;
      case "thunderstorm":
        return Icons.flash_on;
      case "mist":
        return Icons.foggy;
      case "haze":
        return Icons.cloud;
      case "clear":
        return Icons.wb_sunny;
      default:
        return Icons.wb_sunny;
    }
  }

  Future<void> getCurrentLocationWeather() async {
    try {
      final position = await locationService.getCurrentLocation();

      if (!mounted) return;

      await context.read<WeatherProvider>().fetchWeatherByLocation(
            position.latitude,
            position.longitude,
          );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    if (weatherProvider.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: <Widget>[
                  const SizedBox(height: 10),

                  // Search Bar
                  TextField(
                    controller: cityController,
                    decoration: InputDecoration(
                      hintText: "Search City...",
                      hintStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(
                          Icons.my_location,
                          color: Colors.white,
                        ),
                        onPressed: getCurrentLocationWeather,
                      ),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.15),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        weatherProvider.fetchWeather(value);
                      }
                    },
                  ),

                  if (weatherProvider.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        weatherProvider.errorMessage!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                  const SizedBox(height: 10),

                  ElevatedButton.icon(
                    onPressed: () {
                      if (cityController.text.trim().isNotEmpty) {
                        weatherProvider.fetchWeather(
                          cityController.text.trim(),
                        );
                      }
                    },
                    icon: const Icon(Icons.search),
                    label: const Text("Search Weather"),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton.icon(
                    onPressed: getCurrentLocationWeather,
                    icon: const Icon(Icons.my_location),
                    label: const Text("Use Current Location"),
                  ),

                  const SizedBox(height: 30),

                  Icon(
                    getWeatherIcon(
                      weatherProvider.weather?.condition ?? "",
                    ),
                    size: 100,
                    color: Colors.amber,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    weatherProvider.weather == null
                        ? "--°C"
                        : "${weatherProvider.weather!.temperature.round()}°C",
                    style: const TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  Text(
                    weatherProvider.weather?.condition ?? "",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 20,
                    ),
                  ),

                  Text(
                    weatherProvider.weather == null
                        ? "Loading..."
                        : weatherProvider.weather!.cityName,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Weather Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            WeatherInfo(
                              icon: Icons.water_drop,
                              title: "Humidity",
                              value: weatherProvider.weather == null
                                  ? "--"
                                  : "${weatherProvider.weather!.humidity}%",
                            ),
                            WeatherInfo(
                              icon: Icons.air,
                              title: "Wind",
                              value: weatherProvider.weather == null
                                  ? "--"
                                  : "${weatherProvider.weather!.windSpeed} km/h",
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            WeatherInfo(
                              icon: Icons.speed,
                              title: "Pressure",
                              value: weatherProvider.weather == null
                                  ? "--"
                                  : "${weatherProvider.weather!.pressure}",
                            ),
                            const WeatherInfo(
                              icon: Icons.sunny,
                              title: "UV Index",
                              value: "5",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Air Quality Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.air,
                          size: 40,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Air Quality",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          weatherProvider.aqi == null
                              ? "--"
                              : "AQI: ${weatherProvider.aqi!.aqi}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                          ),
                        ),
                        Text(
                          weatherProvider.aqi == null
                              ? "Loading..."
                              : getAqiText(
                                  weatherProvider.aqi!.aqi,
                                ),
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Hourly Forecast",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: weatherProvider.forecast
                          .map(
                            (item) => ForecastItem(
                              item.time.substring(11, 16),
                              "${item.temperature.round()}°",
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String getAqiText(int aqi) {
  switch (aqi) {
    case 1:
      return "Good 😊";
    case 2:
      return "Fair 🙂";
    case 3:
      return "Moderate 😐";
    case 4:
      return "Poor 😷";
    case 5:
      return "Very Poor 🤢";
    default:
      return "--";
  }
}

class WeatherInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const WeatherInfo({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(color: Colors.white70),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class ForecastItem extends StatelessWidget {
  final String time;
  final String temp;

  const ForecastItem(
    this.time,
    this.temp, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            weatherProvider.weather?.condition == "Rain"
                ? Icons.cloudy_snowing
                : weatherProvider.weather?.condition == "Clouds"
                    ? Icons.cloud
                    : Icons.wb_sunny,
            size: 30,
            color: Colors.amber,
          ),
          const SizedBox(height: 5),
          Text(
            time,
            style: const TextStyle(color: Colors.white),
          ),
          Text(
            temp,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
