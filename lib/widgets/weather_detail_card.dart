import 'package:flutter/material.dart';

class WeatherDetailCard  extends StatelessWidget {
    final IconData icon;
  final String title;
  final String value;

  const WeatherDetailCard ({super.key, required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
       
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white
          ),
          child: Column(
            children: [
                 Icon(
            icon,
            color: const Color(0xFF3986D7),
            size: 28,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF78869A),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF17365D),
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
            ],
          ),

    );
  }
}