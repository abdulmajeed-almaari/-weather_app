 import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/cty.dart';


class CityService {
  Future<List<City>> searchCity(String cityName) async {
    List<City> cities = [];

    Uri uri = Uri.https(
      'geocoding-api.open-meteo.com',
      '/v1/search',
      {
        'name': cityName,
        'language': 'ar',
      },
    );

    var response = await http.get(uri);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      if (data['results'] != null) {
        for (var item in data['results']) {
          City city = City.fromJson(item);
          cities.add(city);
        }
      }
    }

    return cities;
  }
}