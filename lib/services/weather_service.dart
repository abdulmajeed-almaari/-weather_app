import "dart:convert";
import 'package:weather_app/models/weather.dart';
import "package:http/http.dart" as http;
class WeatherService {
  Future<Weather> getweather(double latitude,double longitude)async{
        Uri uri=Uri.https(  'api.open-meteo.com',
  '/v1/forecast',
    {
    'latitude': '$latitude',
    'longitude': '$longitude',
    'current': 'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
    'daily': 'temperature_2m_max,weather_code',
     'hourly': 'temperature_2m,weather_code',
     'forecast_hours': '6',
    'timezone': 'auto',
  }
  );
  var respones=await http.get(uri);
  if(respones.statusCode==200){
    // return jsonDecode(respones.body)as Weather;
    return Weather.fromJson(jsonDecode(respones.body));
  }
  else{
    throw Exception("فشل التطبيق في جلب البيانات");
  }
  }
}