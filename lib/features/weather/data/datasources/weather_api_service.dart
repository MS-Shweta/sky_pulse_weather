import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../../../core/constants/app_constants.dart';

class WeatherApiService {
  final Dio dio = Dio();

  Future<Map<String, dynamic>> getWeather(String city) async {
    final response = await dio.get(
      "https://api.openweathermap.org/data/2.5/weather",
      queryParameters: {
        "q": city,
        "appid": AppConstants.apiKey,
        "units": "metric",
      },
    );

    return response.data;
  }

  Future<Map<String, dynamic>> getWeatherByLocation(
      double lat,
      double lon,
      ) async {
    final response = await dio.get(
      "https://api.openweathermap.org/data/2.5/weather",
      queryParameters: {
        "lat": lat,
        "lon": lon,
        "appid": AppConstants.apiKey,
        "units": "metric",
      },
    );

    return response.data;
  }

  Future<Map<String, dynamic>> getForecast(String city) async {
    try {
      final response = await dio.get(
        "https://api.openweathermap.org/data/2.5/forecast",
        queryParameters: {
          "q": city,
          "appid": AppConstants.apiKey,
          "units": "metric",
        },
      );

      return response.data;
    } catch (e) {
      debugPrint("API ERROR => $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAirQuality(
      double lat,
      double lon,
      ) async {
    final response = await dio.get(
      "https://api.openweathermap.org/data/2.5/air_pollution",
      queryParameters: {
        "lat": lat,
        "lon": lon,
        "appid": AppConstants.apiKey,
      },
    );

    return response.data;
  }
}