import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_state.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class GetWearherCubit extends Cubit<WeatherState> {
  WeatherModel? weatherModel;
  GetWearherCubit() : super(WeatherInitialState());

  getWeather({required String name}) async {
    try {
      weatherModel =
          await WeatherService(Dio()).getCurrentWeather(city: name);
      emit(WeatherLoadedState(weatherModel: weatherModel!));
    } catch (e) {
      emit(WeatherFailureState());
    }
  }
}
