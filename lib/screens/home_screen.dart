import 'package:flutter/material.dart';
import '../widgets/hourly_forecast.dart';
import '../widgets/weather_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF456B85),
              Color(0xFF19394F),
            ],
          ),
        ),

        child: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,

            child: SizedBox(
              width: 480,

              child: SingleChildScrollView(
                padding: EdgeInsets.all(25),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.blur_on,
                          color: Colors.white,
                          size: 22,
                        ),

                        SizedBox(width: 8),

                        Text(
                          'AER',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 40),

                    Row(
                      children: [
                        Icon(
                          Icons.near_me,
                          color: Colors.white70,
                          size: 14,
                        ),

                        SizedBox(width: 5),

                        Text(
                          'CURRENT LOCATION',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    Text(
                      'San Francisco',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w300,
                      ),
                    ),

                    SizedBox(height: 5),

                    WeatherDetails(),

                    SizedBox(height: 36),

                    HourlyForecast(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}