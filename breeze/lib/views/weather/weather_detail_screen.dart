import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/weather_controller.dart';

class WeatherDetailScreen extends StatelessWidget {
  final controller = Get.find<WeatherController>();

  @override
  Widget build(BuildContext context) {
    final data = controller.weather.value!;
    return Scaffold(
      appBar: AppBar(title: Text(data.city)),
      body: Column(
        children: [
          Text('${data.temp} °C'),
          Text(data.description),
          Text('Humidity: ${data.humidity}%'),
          Text('Wind: ${data.wind} m/s'),
        ],
      ),
    );
  }
}
