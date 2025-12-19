import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../widgets/weather_card.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Cuaca'),
        backgroundColor: Colors.green,
      ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: WeatherService.getWeather(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snap.hasData || snap.data == null) {
            return const Center(
              child: Text(
                'Gagal memuat data cuaca',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: WeatherCard(weather: snap.data!),
            ),
          );
        },
      ),
    );
  }
}
