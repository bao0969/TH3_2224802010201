import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String _apiKey = 'bd5e378503939ddaee76f12ad7a97608';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<WeatherModel> getWeatherByCity(String cityName) async {
    final url = Uri.parse(
      '$_baseUrl/weather?q=${Uri.encodeComponent(cityName)}&appid=$_apiKey&units=metric&lang=vi',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return WeatherModel.fromJson(data);
    } else if (response.statusCode == 404) {
      throw Exception('Không tìm thấy thành phố: $cityName');
    } else {
      throw Exception('Lỗi kết nối: ${response.statusCode}');
    }
  }

  Future<List<WeatherModel>> getWeatherForCities(List<String> cities) async {
    List<WeatherModel> results = [];
    for (final city in cities) {
      try {
        final weather = await getWeatherByCity(city);
        results.add(weather);
      } catch (_) {
        // skip failed cities
      }
    }
    return results;
  }
}
