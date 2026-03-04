import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:weather_app/additional.dart';
import 'package:weather_app/forecast.dart';
import 'package:weather_app/upper.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  double? temp;
  int? humidity;
  double? windSpeed;
  int? pressure;
  bool isLoading = false;
  String? cityName;
  final TextEditingController _cityController = TextEditingController();

  Future<void> getCurrentWeather() async {
    if (_cityController.text.isEmpty) return;

    setState(() {
      isLoading = true;
      cityName = _cityController.text;
    });

    try {
      const String apiKey = 'e83d3e235d8d263d3cbeb76aad7ad56d';
      final response = await http.get(
        Uri.parse('https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          temp = data['main']['temp'];
          humidity = data['main']['humidity'];
          windSpeed = data['wind']['speed'];
          pressure = data['main']['pressure'];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
          cityName = null;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        cityName = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: InputDecoration(
                      hintText: "Enter city name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.location_city),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: getCurrentWeather,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Colors.white),
                      SizedBox(width: 5),
                      Text(
                        "Search",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (isLoading)
              const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.blueAccent, strokeWidth: 4),
                    SizedBox(height: 16),
                    Text(
                      "Fetching Weather Data...",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              )
            else if (cityName == null)
              const Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cloud_off, size: 100, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      "Search for a city to get weather info",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              Expanded(
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Upper(temp: temp!),
                    ),
                    const SizedBox(height: 20),
                    const Forecast(),
                    const SizedBox(height: 20),
                    Additional(humidity: humidity!, windSpeed: windSpeed!, pressure: pressure!),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
