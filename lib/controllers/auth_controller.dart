import 'package:get/get.dart';
import '../services/database_service.dart';

class AuthController extends GetxController {
  final DatabaseService _db = Get.find<DatabaseService>();
  var username = ''.obs;
  var isLoggedIn = false.obs;

  Future<void> checkSession() async {
    final session = await _db.getSession();
    if (session != null && session['isLoggedIn'] == 1) {
      username.value = session['username'] as String;
      isLoggedIn.value = true;
    } else {
      username.value = '';
      isLoggedIn.value = false;
    }
  }

  String? validateUsername(String value) {
    if (value.length < 5) {
      return 'Username must be at least 5 characters';
    }
    return null;
  }

  String? validatePassword(String value) {
    if (value != '123220144') {
      return 'Invalid credentials';
    }
    return null;
  }

  Future<bool> login(String username, String password) async {
    final usernameError = validateUsername(username);
    if (usernameError != null) {
      return false;
    }

    final passwordError = validatePassword(password);
    if (passwordError != null) {
      return false;
    }

    await _db.saveSession(username);
    this.username.value = username;
    isLoggedIn.value = true;
    return true;
  }

  Future<void> logout() async {
    await _db.clearSession();
    username.value = '';
    isLoggedIn.value = false;
    Get.offAllNamed('/login');
  }
}
