import 'package:flutter/material.dart';
import 'weather_service.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _controller = TextEditingController();
  Map<String, dynamic>? weatherData;

  void getWeather() async {
    final city = _controller.text;
    if (city.isNotEmpty) {
      try {
        final data = await _weatherService.fetchWeather(city);
        setState(() {
          weatherData = data;
        });
      } catch (e) {
        print("Error: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Enter City",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: getWeather,
                ),
              ),
            ),
            SizedBox(height: 20),
            weatherData != null
                ? Column(
                    children: [
                      Text(
                        "${weatherData!["name"]}",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${weatherData!["main"]["temp"]}°C",
                        style: TextStyle(fontSize: 40),
                      ),
                      Text(
                        "${weatherData!["weather"][0]["description"]}",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  )
                : Text("Enter a city to see weather"),
          ],
        ),
      ),
    );
  }
}
