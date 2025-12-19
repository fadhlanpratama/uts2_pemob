import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  static Future<Map<String, dynamic>?> getWeather() async {
    try {
      final url =
          'https://api.open-meteo.com/v1/forecast?latitude=-6.2&longitude=106.8&current_weather=true';

      final response = await http.get(Uri.parse(url));

      print('WEATHER STATUS: ${response.statusCode}');
      print('WEATHER BODY: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      print('Weather error: $e');
    }
    return null;
  }
}
