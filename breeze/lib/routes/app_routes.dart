import 'package:get/get.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/register_screen.dart';
import '../views/weather/home_screen.dart';
import '../views/weather/weather_detail_screen.dart'; // Make sure this file exists

class AppRoutes {
  static const initial = '/login';

  static final routes = [
    GetPage(name: '/login', page: () => LoginScreen()),
    GetPage(name: '/register', page: () => RegisterScreen()),
    GetPage(name: '/home', page: () => HomeScreen()),
    GetPage(name: '/details', page: () => WeatherDetailScreen()), // This must exist
  ];
}
