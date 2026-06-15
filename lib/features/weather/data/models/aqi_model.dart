class AqiModel {
  final int aqi;

  AqiModel({
    required this.aqi,
  });

  factory AqiModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AqiModel(
      aqi: json['list'][0]['main']['aqi'],
    );
  }
}