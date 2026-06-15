class ForecastModel {
  final String time;
  final double temperature;

  ForecastModel({
    required this.time,
    required this.temperature,
  });

  factory ForecastModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ForecastModel(
      time: json['dt_txt'],
      temperature:
      json['main']['temp'].toDouble(),
    );
  }
}