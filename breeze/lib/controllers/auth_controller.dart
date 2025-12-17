import 'package:get/get.dart';
import '../services/local_storage.dart';

class AuthController extends GetxController {

  void register(String email, String password) {
    LocalStorage.saveUser(email, password);
    Get.snackbar('Success', 'Registered successfully');
    Get.offAllNamed('/login');
  }

  void login(String email, String password) {
    if (LocalStorage.login(email, password)) {
      LocalStorage.setLogin(true);
      Get.offAllNamed('/home');
    } else {
      Get.snackbar('Error', 'Invalid credentials');
    }
  }

  void logout() {
    LocalStorage.logout();
    Get.offAllNamed('/login');
  }
}
