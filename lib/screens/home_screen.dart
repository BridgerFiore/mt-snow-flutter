import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/weather_card.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List weatherData = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadWeather();
  }

  Future<void> loadWeather() async {
    final data = await fetchAllWeather();
    setState(() {
      weatherData = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔥 BACKGROUND (HOME = skisend)
          Positioned.fill(
            child: Image.asset(
              'assets/skisend.png',
              fit: BoxFit.cover,
            ),
          ),

          // 🔥 OVERLAY
          Positioned.fill(
            child: Container(
              color: const Color.fromRGBO(20, 30, 45, 0.65),
            ),
          ),

          Column(
            children: [
              const Navbar(),

              const SizedBox(height: 30),

              const Text(
                "Montana Mountain Weather Report",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Current weather conditions for Montana ski areas.",
                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 20),

              if (loading)
                const CircularProgressIndicator()
              else
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                    ),
                    itemCount: weatherData.length,
                    itemBuilder: (context, index) {
                      final area = weatherData[index];

                      return WeatherCard(
                        name: area['name'],
                        temp: area['currentTemp'],
                        daily: area['daily'],
                      );  
                    },
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}