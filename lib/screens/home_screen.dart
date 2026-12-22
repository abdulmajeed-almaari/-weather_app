 
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/cty.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/widgets/Daily_forecast_card.dart';
import 'package:weather_app/widgets/hourly_forecast_card.dart';
import 'package:weather_app/widgets/weather_detail_card.dart';
import 'package:weather_app/services/location_service.dart';
import 'package:weather_app/services/city_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  WeatherService weatherService = WeatherService();
  LocationService locationService = LocationService();
  CityService cityService = CityService();
  TextEditingController cityController = TextEditingController();

  Weather? weather;
  bool isLoading = true;
  List<City> cities = [];

  String cityName = 'موقعك الحالي';

  @override
  void initState() {
    super.initState();
    loadWeather();
    //  testCitySearch();
  }

//   Future<void> testCitySearch() async {
//   await cityService.searchCity('Sana\'a');
// }

  Future<void> searchCities(String cityName) async {
    List<City> results = await cityService.searchCity(cityName);

    setState(() {
      cities = results;
    });
  }

  Future<void> loadWeather() async {
    try {
      // Weather data = await weatherService.getweather(
      //   15.3694,
      //   44.1910,
      // );
      Position? position = await locationService.getLocation();

      if (position == null) {
        if (!mounted) return;
        setState(() {
          isLoading = false;
        });
        return;
      }

      Weather data = await weatherService.getweather(
        position.latitude,
        position.longitude,
      );
      if (!mounted) return;

      setState(() {
        weather = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      print("حدث خطأ: $e");
    }
  }

  // تحديد أول ساعة قادمة
  int get currentHourIndex {
    final times = weather?.hourlyTimes;

    if (times == null || times.isEmpty) return 0;

    final index = times.indexWhere(
      (time) => DateTime.parse(time).isAfter(DateTime.now()),
    );

    return index == -1 ? 0 : index;
  }

  // عدد الساعات المتوفرة
  int get hourlyCount {
    final times = weather?.hourlyTimes;
    final temperatures = weather?.hourlyTemperatures;
    final codes = weather?.hourlyWeatherCodes;

    if (times == null || temperatures == null || codes == null) {
      return 0;
    }

    int count = times.length;

    if (temperatures.length < count) {
      count = temperatures.length;
    }

    if (codes.length < count) {
      count = codes.length;
    }

    return count;
  }

  //  نهاية الساعات المعروضة
  int get hourlyEndIndex {
    final end = currentHourIndex + 6;

    return end > hourlyCount ? hourlyCount : end;
  }

  //    رمز الطقس
  IconData getWeatherIcon(int code) {
    switch (code) {
      case 0:
        return Icons.wb_sunny;
      case 1:
      case 2:
        return Icons.wb_cloudy;
      case 3:
      case 45:
      case 48:
        return Icons.cloud;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
      case 80:
      case 81:
      case 82:
        return Icons.grain;
      case 71:
      case 73:
      case 75:
        return Icons.ac_unit;
      case 95:
      case 96:
      case 99:
        return Icons.thunderstorm;
      default:
        return Icons.cloud;
    }
  }

  // إ توقعات الساعة
  Widget buildHourlyCard(int index) {
    final hour = DateTime.parse(
      weather!.hourlyTimes![index],
    );

    final temperature =
        weather!.hourlyTemperatures![index];

    final code =
        weather!.hourlyWeatherCodes![index];

    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: HourlyForecastCard(
        time: '${hour.hour.toString().padLeft(2, '0')}:00',
        icon: getWeatherIcon(code),
        temperature: '${temperature.round()}°',
      ),
    );
  }

  String getDayName(String date) {
    DateTime day = DateTime.parse(date);

    switch (day.weekday) {
      case 1:
        return 'الاثنين';
      case 2:
        return 'الثلاثاء';
      case 3:
        return 'الأربعاء';
      case 4:
        return 'الخميس';
      case 5:
        return 'الجمعة';
      case 6:
        return 'السبت';
      case 7:
        return 'الأحد';
      default:
        return '';
    }
  }

  int get dailyCount {
    if (weather?.dailyTimes == null ||
        weather?.dailyMaxTemperatures == null ||
        weather?.dailyWeatherCodes == null) {
      return 0;
    }

    return [
      weather!.dailyTimes!.length,
      weather!.dailyMaxTemperatures!.length,
      weather!.dailyWeatherCodes!.length,
    ].reduce((a, b) => a < b ? a : b);
  }

  Future<void> selectCity(City city) async {
    cityController.text = city.name ?? '';
    setState(() {
      isLoading = true;
      cities = [];
      cityName = city.name ?? '';
    });

    try {
      Weather data = await weatherService.getweather(
        city.latitude!,
        city.longitude!,
      );

      if (!mounted) return;

      setState(() {
        weather = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      print('حدث خطأ: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "تطبيق الطقس",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF17365D),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                TextField(
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  controller: cityController,
                  onChanged: (value) {
                    searchCities(value);
                  },
                  decoration: InputDecoration(
                    hintText: "بحث عن المدينه",
                    hintStyle: TextStyle(
                      color: Color(0xFF78869A),
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Color(0xFF3986D7),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                if (cities.isNotEmpty)
                  Column(
                    children: cities.map((city) {
                      return ListTile(
                        onTap: () {
                          selectCity(city);
                        },
                        title: Text(city.name ?? ''),
                        subtitle: Text(city.country ?? ''),
                      );
                    }).toList(),
                  ),

                SizedBox(height: 25),

                // بطاقة الطقس الرئيسية
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Color(0xFF3986D7),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      Text(
                        cityName,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 15),

                      Text(
                        '${weather?.temperature ?? '--'}°',
                        style: TextStyle(
                          fontSize: 55,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      Icon(
                        Icons.cloud,
                        size: 65,
                        color: Colors.white,
                      ),

                      SizedBox(height: 10),

                      Text(
                        isLoading
                            ? 'جاري تحميل الطقس...'
                            : weather?.weatherDescription ??
                                'تعذر تحميل الطقس',
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "تفاصيل الطقس",
                    style: TextStyle(
                      color: Color(0xFF17365D),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // تفاصيل الطقس
                Row(
                  children: [
                    Expanded(
                      child: WeatherDetailCard(
                        icon: Icons.water_drop,
                        title: 'الرطوبة',
                        value: isLoading
                            ? '--%'
                            : '${weather?.humidity ?? '--'}%',
                      ),
                    ),

                    SizedBox(width: 10),

                    Expanded(
                      child: WeatherDetailCard(
                        icon: Icons.air,
                        title: 'الرياح',
                        value: isLoading
                            ? '-- km/h'
                            : '${weather?.windSpeed ?? '--'} km/h',
                      ),
                    ),

                    SizedBox(width: 10),

                    Expanded(
                      child: WeatherDetailCard(
                        icon: Icons.thermostat,
                        title: 'العظمى',
                        value: isLoading
                            ? '--°'
                            : '${weather?.maxTemperature ?? '--'}°',
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "توقعات الساعات القادمة",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF17365D),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // توقعات الساعات الحقيقية
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      if (isLoading)
                        Text('جاري تحميل التوقعات...')
                      else if (hourlyCount == 0)
                        Text('لا توجد توقعات متاحة')
                      else
                        for (
                          int i = currentHourIndex;
                          i < hourlyEndIndex;
                          i++
                        )
                          buildHourlyCard(i),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "توقعات الأيام القادمة",
                    style: TextStyle(
                      color: Color(0xFF17365D),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 10),

                if (isLoading)
                  Text('جاري تحميل التوقعات...')
                else if (dailyCount == 0)
                  Text('لا توجد توقعات متاحة')
                else
                  for (int i = 0; i < 5 && i < dailyCount; i++)
                    DailyForecastCard(
                      day: getDayName(weather!.dailyTimes![i]),
                      icon: getWeatherIcon(weather!.dailyWeatherCodes![i]),
                      temperature:
                          '${weather!.dailyMaxTemperatures![i].round()}°',
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
