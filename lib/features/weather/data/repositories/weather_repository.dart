import '../datasources/weather_api_service.dart';
import '../models/forecast_model.dart';
import '../models/weather_model.dart';
import '../models/aqi_model.dart';

class WeatherRepository {
  final WeatherApiService apiService = WeatherApiService();

  Future<WeatherModel> getWeather(String city) async {
    final data = await apiService.getWeather(city);
    return WeatherModel.fromJson(data);
  }

  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    final data = await apiService.getWeatherByLocation(lat, lon);
    return WeatherModel.fromJson(data);
  }

  Future<List<ForecastModel>> getForecast(String city) async {
    final data = await apiService.getForecast(city);
    List forecastList = data['list'];

    return forecastList
        .take(5)
        .map(
          (e) => ForecastModel.fromJson(e),
        )
        .toList();
  }

  Future<AqiModel> getAirQuality(
    double lat,
    double lon,
  ) async {
    final data = await apiService.getAirQuality(
      lat,
      lon,
    );

    return AqiModel.fromJson(data);
  }
}
