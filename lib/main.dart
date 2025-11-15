import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_wearher_cubit.dart';
import 'package:weather_app/cubits/get_weather_state.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWearherCubit(),
      child: BlocBuilder<GetWearherCubit, WeatherState>(
        builder: (context, state) {
          return MaterialApp(
            theme: ThemeData(
                primarySwatch: getColorTheme(
                    BlocProvider.of<GetWearherCubit>(context)
                        .weatherModel
                        ?.condition)),
            debugShowCheckedModeBanner: false,
            home: const HomeView(),
          );
        },
      ),
    );
  }
}



MaterialColor getColorTheme(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  switch (condition) {
    // ☀️ Clear / Sunny
    case 'Sunny':
    case 'Clear':
      return Colors.amber;

    // 🌤 Partly cloudy
    case 'Partly cloudy':
      return Colors.lightBlue;

    // ☁️ Clouds
    case 'Cloudy':
      return Colors.blueGrey;
    case 'Overcast':
      return Colors.grey;

    // 🌫 Mist / Fog
    case 'Mist':
    case 'Fog':
      return Colors.blueGrey;
    case 'Freezing fog':
      return Colors.indigo;

    // 🌧 Light rain / drizzle
    case 'Patchy light drizzle':
    case 'Light drizzle':
    case 'Patchy light rain':
    case 'Light rain':
    case 'Light rain shower':
      return Colors.lightBlue;

    // 🌧 Moderate rain
    case 'Moderate rain at times':
    case 'Moderate rain':
    case 'Moderate or heavy rain shower':
      return Colors.blue;

    // 🌧 Heavy rain
    case 'Heavy rain at times':
    case 'Heavy rain':
    case 'Torrential rain shower':
      return Colors.indigo;

    // ❄️ Snow
    case 'Patchy snow possible':
    case 'Patchy light snow':
    case 'Light snow':
    case 'Light snow showers':
      return Colors.cyan;

    case 'Patchy moderate snow':
    case 'Moderate snow':
    case 'Moderate or heavy snow showers':
      return Colors.lightBlue;

    case 'Patchy heavy snow':
    case 'Heavy snow':
      return Colors.blueGrey;

    // 🌨 Sleet / Freezing rain
    case 'Patchy sleet possible':
    case 'Light sleet':
    case 'Light sleet showers':
      return Colors.teal;

    case 'Moderate or heavy sleet':
    case 'Moderate or heavy sleet showers':
      return Colors.blueGrey;

    case 'Light freezing rain':
    case 'Freezing drizzle':
      return Colors.indigo;

    case 'Moderate or heavy freezing rain':
    case 'Heavy freezing drizzle':
      return Colors.deepPurple;

    // 🌩 Thunder
    case 'Thundery outbreaks possible':
    case 'Patchy light rain with thunder':
    case 'Moderate or heavy rain with thunder':
      return Colors.deepPurple;

    case 'Patchy light snow with thunder':
    case 'Moderate or heavy snow with thunder':
      return Colors.deepPurple;

    // ❄️ Blizzard / Ice
    case 'Blowing snow':
    case 'Blizzard':
    case 'Ice pellets':
    case 'Light showers of ice pellets':
    case 'Moderate or heavy showers of ice pellets':
      return Colors.blueGrey;

    default:
      return Colors.blueGrey; // fallback
  }
}