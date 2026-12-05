import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/models/weather_model.dart';

void main() {
  group('WeatherModel.fromJson', () {
    final json = {
      'location': {
        'name': 'Cairo',
        'region': 'Al Qahirah',
        'country': 'Egypt',
      },
      'current': {
        'last_updated': '2025-01-15 12:30',
        'condition': {
          'text': 'Sunny',
          'icon': '//cdn.weatherapi.com/weather/64x64/day/113.png',
        },
      },
      'forecast': {
        'forecastday': [
          {
            'day': {
              'avgtemp_c': 21.5,
              'maxtemp_c': 26.0,
              'mintemp_c': 16.0,
            },
          },
        ],
      },
    };

    test('reads the location, condition and temperatures', () {
      final model = WeatherModel.fromJson(json);

      expect(model.cityName, 'Cairo');
      expect(model.region, 'Al Qahirah');
      expect(model.country, 'Egypt');
      expect(model.weatherCondition, 'Sunny');
      expect(model.image, '//cdn.weatherapi.com/weather/64x64/day/113.png');
      expect(model.temp, 21.5);
      expect(model.maxTemp, 26.0);
      expect(model.minTemp, 16.0);
      expect(model.date, DateTime.parse('2025-01-15 12:30'));
    });
  });

  group('WeatherModelError.fromJson', () {
    test('reads the API error message', () {
      final error = WeatherModelError.fromJson({
        'error': {'message': 'No matching location found.'},
      });

      expect(error.message, 'No matching location found.');
    });
  });

  group('weather states', () {
    test('failure state keeps the error it was given', () {
      final error = WeatherModelError(message: 'Oops');
      final state = WeatherFailureState(error);

      expect(state.weatherModelError.message, 'Oops');
    });

    test('initial state is a GetWeatherState', () {
      expect(WeatherInitialState(), isA<GetWeatherState>());
    });
  });
}
