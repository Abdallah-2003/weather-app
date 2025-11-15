class WeatherModel {
  
  final String name;
  final DateTime date;
  final String? image;
  final double temp;
  final double minTemp;
  final double maxTemp;
  final String condition;

  WeatherModel(
      {this.image,
      required this.name,
      required this.date,
      required this.temp,
      required this.minTemp,
      required this.maxTemp,
      required this.condition});

  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      name: json['location']['name'],
      date: DateTime.parse(json['current']['last_updated']),
      temp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      condition: json['forecast']['forecastday'][0]['day']['condition']['text'],
      image: json['forecast']['forecastday'][0]['day']['condition']['icon']
    );
  }
}
