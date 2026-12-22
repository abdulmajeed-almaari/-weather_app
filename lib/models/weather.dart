class Weather {
  
  double?temperature;
  int?humidity;
  int?weatherCode;
  double? windSpeed;
  double? maxTemperature;
  List<String>? hourlyTimes;
List<double>? hourlyTemperatures;
List<int>? hourlyWeatherCodes;
List<String>? dailyTimes;
List<double>? dailyMaxTemperatures;
List<int>? dailyWeatherCodes;
  Weather(this.temperature,this.humidity,this.weatherCode,this.windSpeed,
  this.maxTemperature,this.hourlyTemperatures,
  this.hourlyTimes,this.hourlyWeatherCodes,this.dailyTimes
  ,this.dailyMaxTemperatures,this.dailyWeatherCodes);
 Weather.fromJson(Map<String, dynamic> json)
    : temperature =
          (json["current"]["temperature_2m"] as num).toDouble(),
      humidity = json["current"]["relative_humidity_2m"],
      weatherCode = json["current"]["weather_code"],
      windSpeed =
          (json["current"]["wind_speed_10m"] as num).toDouble(),
      maxTemperature =
          (json["daily"]["temperature_2m_max"][0] as num).toDouble(),
      hourlyTimes =
          List<String>.from(json["hourly"]["time"]),
      hourlyTemperatures =
          (json["hourly"]["temperature_2m"] as List)
              .map((e) => (e as num).toDouble())
              .toList(),
      hourlyWeatherCodes =
          List<int>.from(json["hourly"]["weather_code"]),
           dailyTimes =
    List<String>.from(json["daily"]["time"]),
dailyMaxTemperatures =
    (json["daily"]["temperature_2m_max"] as List)
        .map((e) => (e as num).toDouble())
        .toList(),
dailyWeatherCodes =
    List<int>.from(json["daily"]["weather_code"]);
          
           
          
 String get weatherDescription {
  switch (weatherCode) {
    case 0:
      return 'صافي';
    case 1:
      return 'غالبًا صافٍ';
    case 2:
      return 'غائم جزئيًا';
    case 3:
      return 'غائم';
    default:
      return 'حالة جوية غير معروفة';
  }
}
}
 