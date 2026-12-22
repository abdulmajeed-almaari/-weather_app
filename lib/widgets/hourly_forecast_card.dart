import 'package:flutter/material.dart';

class HourlyForecastCard  extends StatelessWidget {
   final String time;
  final IconData icon;
  final String temperature;
  const HourlyForecastCard ({super.key, required this.time, required this.icon, required this.temperature});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 85,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        
      ),
      child: Column(
        children: [
          Text(
            time,
            style: TextStyle(
              color: Color(0xFF78869A),
              fontSize: 13
            ),
          ),
          const SizedBox(height: 12,),
          Icon(
            icon,
            color: Color(0xFF3986D7),
            size: 30,

          ),
          const SizedBox(height: 12),
          Text(
            temperature,
            style: TextStyle(
              color: Color(0xFF17365D),
              fontSize: 17,
              fontWeight: FontWeight.bold
            ),
          )
        ],
      ),
    );
  }
}