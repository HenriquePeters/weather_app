import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "579ea3687f054fc9add235757251908"; //Chave API
  final String baseUrl = "http://api.weatherapi.com/v1";

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    final url = Uri.parse("$baseUrl/current.json?key=$apiKey&q=$city&lang=pt");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Erro ao buscar clima");
    }
  }
}
