import 'package:cloud_firestore/cloud_firestore.dart';
import 'weather_service.dart';

final db = FirebaseFirestore.instance;

Future<void> saveAllWeatherToFirestore() async {
  final weatherData = await fetchAllWeather();

  for (var area in weatherData) {
    await db.collection('weather').doc(area['name']).set({
      "name": area['name'],
      "currentTemp": area['currentTemp'],
      "daily": area['daily'],
      "lastUpdated": DateTime.now().toIso8601String(),
    });
  }
}