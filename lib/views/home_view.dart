import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_wearher_cubit.dart';
import 'package:weather_app/cubits/get_weather_state.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/views/search_view.dart';
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: getColorTheme(
                    BlocProvider.of<GetWearherCubit>(context)
                        .weatherModel
                        ?.condition),
          title: const Text(
            'Weather App',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          actions: [
            IconButton(
                color: Colors.white,
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SearchView(),
                      ));
                },
                icon: const Icon(Icons.search))
          ],
        ),
        body: BlocBuilder<GetWearherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherInitialState) {
              return const NoWeatherBody();
            } else if (state is WeatherLoadedState) {
              return  WeatherInfoBody(
                weatherModel: state.weatherModel,
              );
            } else {
              return const Text('Oops! Try again');
            }
          },
        ));
  }
}


/*
create states
create cubit
create function
provide cubit
integrate cubit
trigger cubit
 */