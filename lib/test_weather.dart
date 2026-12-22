import 'package:weather_app/models/weather.dart';
import 'package:weather_app/services/weather_service.dart';
void main() {
  testWeather();
}
WeatherService weatherService=WeatherService();

void testWeather() async {
  Weather weather = await weatherService.getweather(15.3694, 44.1910);
  print('درجة الحرارة: ${weather.temperature}');
print('الرطوبة: ${weather.humidity}');
print('رمز الطقس: ${weather.weatherCode}');
print('حالة الطقس: ${weather.weatherDescription}');
}
