import 'package:hive/hive.dart';

class LocalStorage {
  static const boxName = 'appBox';

  static Box get box => Hive.box(boxName);

  // Save user (multiple users)
  static void saveUser(String email, String password) {
    Map users = box.get('users', defaultValue: {});
    users[email] = password;
    box.put('users', users);
  }

  // Login check
  static bool login(String email, String password) {
    Map users = box.get('users', defaultValue: {});
    return users[email] == password;
  }

  // Login status
  static void setLogin(bool value) {
    box.put('isLoggedIn', value);
  }

  static bool isLoggedIn() {
    return box.get('isLoggedIn', defaultValue: false);
  }

  // Logout (DO NOT delete users)
  static void logout() {
    box.put('isLoggedIn', false);
  }
}
