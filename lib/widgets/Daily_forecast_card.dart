import 'package:flutter/material.dart';

class DailyForecastCard extends StatelessWidget {
   final String day;
  final IconData icon;
  final String temperature;
  const DailyForecastCard({super.key, required this.day, required this.icon, required this.temperature});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding:EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15)
      ),
      child: Row(
        children: [
          Expanded(child: 
          Text(
            day,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17365D)
            ),
          )),
            Icon(
            icon,
            color: const Color(0xFF3986D7),
            size: 28,
          ),
          const SizedBox(width: 20),
          Text(
            temperature,
            style: const TextStyle(
              color: Color(0xFF17365D),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}