import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  // List of major cities in Nepal with their coordinates
  static const List<Map<String, dynamic>> nepaliCities = [
    {'name': 'Kathmandu', 'lat': 27.7172, 'lon': 85.3240},
    {'name': 'Pokhara', 'lat': 28.2096, 'lon': 83.9856},
    {'name': 'Lalitpur', 'lat': 27.6667, 'lon': 85.3167},
    {'name': 'Bharatpur', 'lat': 27.6833, 'lon': 84.4333},
    {'name': 'Biratnagar', 'lat': 26.4833, 'lon': 87.2833},
    {'name': 'Birgunj', 'lat': 27.0000, 'lon': 84.8667},
    {'name': 'Dharan', 'lat': 26.8167, 'lon': 87.2833},
    {'name': 'Butwal', 'lat': 27.7000, 'lon': 83.4500},
    {'name': 'Hetauda', 'lat': 27.4167, 'lon': 85.0333},
    {'name': 'Nepalgunj', 'lat': 28.0500, 'lon': 81.6167},
    {'name': 'Itahari', 'lat': 26.6667, 'lon': 87.2667},
    {'name': 'Dhangadhi', 'lat': 28.7000, 'lon': 80.6000},
    {'name': 'Bhaktapur', 'lat': 27.6711, 'lon': 85.4294},
    {'name': 'Janakpur', 'lat': 26.7271, 'lon': 85.9239},
    {'name': 'Bhairahawa', 'lat': 27.5000, 'lon': 83.4500},
  ];

  Future<Map<String, dynamic>?> fetchWeather(String city) async {
    final apiKey = '2f3903f5f6ef723a56cc75eee2a0247d'; 
    final url = 'https://api.openweathermap.org/data/2.5/weather?q=$city,Nepal&appid=$apiKey&units=metric';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'temp': data['main']['temp'].round(),
          'feels_like': data['main']['feels_like'].round(),
          'humidity': data['main']['humidity'],
          'wind_speed': data['wind']['speed'],
          'description': data['weather'][0]['description'],
          'icon': data['weather'][0]['icon'],
          'city': data['name'],
          'country': data['sys']['country'],
        };
      }
    } catch (e) {
      print('Error fetching weather: $e');
    }
    return null;
  }

  Future<Map<String, dynamic>?> fetchWeatherByCoordinates(double lat, double lon) async {
    final apiKey = '2f3903f5f6ef723a56cc75eee2a0247d'; // Replace with your actual OpenWeatherMap API key
    final url = 'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric';

    try {
      print('Fetching weather for coordinates: lat=$lat, lon=$lon');
      await Future.delayed(Duration(seconds: 1)); // Add this before the API call
      final response = await http.get(Uri.parse(url));
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'temp': data['main']['temp'].round(),
          'feels_like': data['main']['feels_like'].round(),
          'humidity': data['main']['humidity'],
          'wind_speed': data['wind']['speed'],
          'description': data['weather'][0]['description'],
          'icon': data['weather'][0]['icon'],
          'city': data['name'],
          'country': data['sys']['country'],
        };
      } else {
        print('API Error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Error fetching weather: $e');
    }
    return null;
  }
}
