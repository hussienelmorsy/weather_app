# Weather App

A Flutter weather app that uses the BLoC pattern (Cubit). Search the weather by city or country, or use your current location.

## Features

- Search weather by city or country
- Use the device location (GPS) to get local weather
- Background color changes with the weather condition
- Loading skeletons and error messages from the API

## Tech stack

- Flutter and Dart
- flutter_bloc (Cubit) for state management
- Dio for HTTP requests to [WeatherAPI](https://www.weatherapi.com/) (`forecast.json`)
- geolocator and geocoding for the current location
- google_fonts, cached_network_image, skeletonizer, shimmer, connectivity_plus

## Getting started

1. Clone the project:
   ```bash
   git clone https://github.com/hussienelmorsy/weather_app.git
   cd weather_app
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Get a free API key from [weatherapi.com](https://www.weatherapi.com/).
4. Run the app and pass the key at build time. It is not stored in the code:
   ```bash
   flutter run --dart-define=WEATHER_API_KEY=your_key
   ```

Without the key the API returns an error and the app shows an error message.

## Project structure

```
lib/
  cubits/      GetWeatherCubit and its states
  models/      WeatherModel
  services/    WeatherService (Dio calls to WeatherAPI)
  functions/   location helpers
  screens/     app screens
  widgets/     reusable UI
  styles/      colors and text styles
test/          model and state tests
```
