import 'package:flutter/material.dart';

class WeatherCard extends StatelessWidget {
  final String name;
  final num temp;
  final Map daily;

  const WeatherCard({
    super.key,
    required this.name,
    required this.temp,
    required this.daily,
  });

  // 🔥 Convert weather code → readable label
  String getWeatherLabel(int code) {
    if (code == 0) return "Clear";
    if (code == 1 || code == 2) return "Partly Cloudy";
    if (code == 3) return "Cloudy";
    if (code >= 45 && code <= 48) return "Fog";
    if (code >= 51 && code <= 67) return "Drizzle";
    if (code >= 71 && code <= 77) return "Snow";
    if (code >= 80 && code <= 82) return "Rain";
    if (code >= 85 && code <= 86) return "Snow Showers";
    if (code >= 95) return "Storm";
    return "Unknown";
  }

  // 🔥 Optional: format date (Mon, Tue, etc.)
  String formatDay(String date) {
    final d = DateTime.parse(date);
    const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return days[d.weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    final maxTemps = daily["temperature_2m_max"] ?? [];
    final minTemps = daily["temperature_2m_min"] ?? [];
    final snowfall = daily["snowfall_sum"] ?? [];
    final weatherCodes = daily["weather_code"] ?? [];
    final dates = daily["time"] ?? [];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade800),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // 🏔️ Title
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 6),

          // 🌤️ Current condition
          Text(
            getWeatherLabel(weatherCodes.isNotEmpty ? weatherCodes[0] : 0),
            style: const TextStyle(color: Color(0xFF1E7FBC)),
          ),

          const SizedBox(height: 6),

          // 🌡️ Current temp
          Text(
            "$temp°F",
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E7FBC),
            ),
          ),

          const SizedBox(height: 12),

          // 🔥 Summary row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              summaryBox(
                  "High", maxTemps.isNotEmpty ? "${maxTemps[0]}°F" : "--"),
              summaryBox(
                  "Low", minTemps.isNotEmpty ? "${minTemps[0]}°F" : "--"),
              summaryBox(
                  "Snow", snowfall.isNotEmpty ? "${snowfall[0]} in" : "--"),
            ],
          ),

          const SizedBox(height: 12),

          // 🔮 Forecast grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final maxTemp =
                  maxTemps.length > index ? maxTemps[index] : "--";
              final code =
                  weatherCodes.length > index ? weatherCodes[index] : 0;
              final date =
                  dates.length > index ? formatDay(dates[index]) : "Day";

              return forecastTile(
                date,
                "$maxTemp°",
                getWeatherLabel(code),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget summaryBox(String label, String value) {
    return Container(
      width: 70,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(value,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }

  Widget forecastTile(String day, String temp, String label) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: const TextStyle(fontSize: 10)),
          Text(temp,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Text(label,
              style:
                  const TextStyle(fontSize: 10, color: Color(0xFF9fdcff))),
        ],
      ),
    );
  }
}