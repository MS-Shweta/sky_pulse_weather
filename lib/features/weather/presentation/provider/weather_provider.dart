import 'package:flutter/material.dart';
import '../../data/models/aqi_model.dart';
import '../../data/models/forecast_model.dart';
import '../../data/models/weather_model.dart';
import '../../data/repositories/weather_repository.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherRepository repository = WeatherRepository();

  WeatherModel? weather;
  List<ForecastModel> forecast = [];
  AqiModel? aqi;
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchWeather(String city) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      weather = await repository.getWeather(city);
      forecast = await repository.getForecast(city);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint("PROVIDER ERROR => $e");
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchWeatherByLocation(
    double lat,
    double lon,
  ) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      weather = await repository.getWeatherByLocation(
        lat,
        lon,
      );

      aqi = await repository.getAirQuality(
        lat,
        lon,
      );

      if (weather != null) {
        forecast = await repository.getForecast(
          weather!.cityName,
        );
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint("PROVIDER ERROR => $e");
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }
}
