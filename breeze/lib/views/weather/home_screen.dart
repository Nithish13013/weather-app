import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/weather_controller.dart';
import '../../controllers/auth_controller.dart';
import '../auth/login_screen.dart'; // adjust path if needed

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final TextEditingController city = TextEditingController();
  final WeatherController weatherController = Get.put(WeatherController());
  final AuthController auth = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🌄 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background1.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🌤️ UI Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),

                  /// 🔝 Title + Logout Icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 40), // Keeps title visually centered

                      const Text(
                        'Breeze',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w200,
                          fontFamily: "havoc",
                          color: Colors.white,
                        ),
                      ),

                      /// 🚪 Logout Icon
                      IconButton(
                        icon: const Icon(
                          Icons.logout,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          Get.defaultDialog(
                            title: "Logout",
                            middleText: "Are you sure you want to logout?",
                            textConfirm: "Yes",
                            textCancel: "No",
                            confirmTextColor: Colors.white,
                            onConfirm: () {
                              auth.logout();
                            },
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// 🔍 City Search
                  TextField(
                    controller: city,
                    textAlign: TextAlign.start,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        FocusScope.of(context).unfocus();
                        weatherController.getWeather(value.trim());
                      }
                    },
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: 'Enter Your City',
                      hintStyle: const TextStyle(color: Colors.black54),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.85),
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  /// ⏳ Loader
                  Obx(() => weatherController.isLoading.value
                      ? const Padding(
                          padding: EdgeInsets.only(top: 20),
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : const SizedBox()),

                  const SizedBox(height: 40),

                  /// 🌦️ Weather Result
                  Obx(() {
                    final weather = weatherController.weather.value;
                    if (weather == null) return const SizedBox();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        /// City Name
                        Text(
                          weather.city,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w300,
                            fontFamily: "havoc",
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 30),

                        /// Weather Image
                        Image.asset(
                          _getWeatherImage(weather.description),
                          height: 120,
                        ),

                        const SizedBox(height: 50),

                        /// Temperature
                        Text(
                          "${weather.temp.toStringAsFixed(1)}°C",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 35,
                            fontFamily: "havoc",
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 15),

                        /// Condition
                        Text(
                          weather.description.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                            fontFamily: "havoc",
                            color: Colors.white,
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🌦️ Weather Image Mapper
  String _getWeatherImage(String condition) {
    final c = condition.toLowerCase();

    if (c.contains('sun') || c.contains('clear')) {
      return 'assets/images/sun.png';
    } else if (c.contains('cloud')) {
      return 'assets/images/clouds.png';
    } else if (c.contains('rain')) {
      return 'assets/images/rain.png';
    } else if (c.contains('snow')) {
      return 'assets/images/snow.png';
    } else if (c.contains('haze') ||
        c.contains('mist') ||
        c.contains('fog') ||
        c.contains('smoke')) {
      return 'assets/images/haze.png';
    } else {
      return 'assets/images/sun.png';
    }
  }
}
