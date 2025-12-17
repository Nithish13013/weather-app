import 'package:get/get.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherController extends GetxController {
  var isLoading = false.obs;
  Rx<WeatherModel?> weather = Rx<WeatherModel?>(null);

  Future<void> getWeather(String city) async {
    if (city.isEmpty) {
      Get.snackbar("Error", "Please enter a city");
      return;
    }

    isLoading.value = true;

    try {
      weather.value = await WeatherService.fetchWeather(city);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}