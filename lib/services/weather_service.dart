import 'dart:convert';
import 'package:http/http.dart' as http;

final skiAreas = [
  {"id": "big_sky", "name": "Big Sky Resort", "lat": 45.28, "lon": -111.40},
  {"id": "bridger_bowl", "name": "Bridger Bowl", "lat": 45.82, "lon": -110.90},
  {"id": "snowbowl", "name": "Montana Snowbowl", "lat": 46.84, "lon": -114.00},
  {"id": "whitefish", "name": "Whitefish Mountain Resort", "lat": 48.48, "lon": -114.35},
  {"id": "discovery", "name": "Discovery Ski Area", "lat": 46.22, "lon": -113.23},
  {"id": "lost_trail", "name": "Lost Trail Powder Mountain", "lat": 45.69, "lon": -113.95},
  {"id": "red_lodge", "name": "Red Lodge Mountain", "lat": 45.18, "lon": -109.34},
  {"id": "great_divide", "name": "Great Divide Ski Area", "lat": 46.76, "lon": -112.31},
  {"id": "blacktail", "name": "Blacktail Mountain", "lat": 47.88, "lon": -114.35},
  {"id": "showdown", "name": "Showdown Montana", "lat": 46.84, "lon": -110.76},
  {"id": "lookout_pass", "name": "Lookout Pass Ski Area", "lat": 47.45, "lon": -115.70},
  {"id": "turner", "name": "Turner Mountain", "lat": 48.58, "lon": -115.63},
  {"id": "maverick", "name": "Maverick Mountain", "lat": 45.44, "lon": -112.98},
  {"id": "teton_pass", "name": "Teton Pass Ski Resort", "lat": 47.93, "lon": -112.78},
  {"id": "bear_paw", "name": "Bear Paw Ski Bowl", "lat": 48.27, "lon": -109.86},
  {"id": "beartooth_basin", "name": "Beartooth Basin", "lat": 45.01, "lon": -109.42},
];

Future<List> fetchAllWeather() async {
  List results = [];

  for (var area in skiAreas) {
    final url =
        "https://api.open-meteo.com/v1/forecast?latitude=${area['lat']}&longitude=${area['lon']}"
        "&current=temperature_2m"
        "&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_sum,snowfall_sum"
        "&temperature_unit=fahrenheit"
        "&precipitation_unit=inch"
        "&timezone=America/Denver"
        "&forecast_days=7";

    final res = await http.get(Uri.parse(url));
    final data = json.decode(res.body);

    results.add({
      "name": area["name"],
      "currentTemp": data["current"]["temperature_2m"],
      "daily": data["daily"],
    });
  }

  return results;
}