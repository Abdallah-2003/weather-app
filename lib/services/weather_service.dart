import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'http://api.weatherapi.com/v1';
  final String apiKey = '255b5976343a4089b72130251251109';
  WeatherService(this.dio);

  Future<WeatherModel> getCurrentWeather({required String city}) async {
    
    try {
      Response response = await dio.get('$baseUrl/forecast.json?key=$apiKey&q=$city&days=1');
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
  } on DioException catch (e) {
    final String errorMessage = e.response?.data['error']['message'] ?? 'Oops! try later.';
    throw Exception(errorMessage);
  } catch (e) {
    throw Exception('Oops! try later.');
  }
    
    
    
  }
}
