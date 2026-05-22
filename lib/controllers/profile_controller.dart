import 'package:get/get.dart';
import '../services/database_service.dart';

class ProfileController extends GetxController {
  final DatabaseService _db = Get.find<DatabaseService>();

  var username = ''.obs;
  var selectedHouse = ''.obs;

  Future<void> loadProfile() async {
    final session = await _db.getSession();
    if (session != null) {
      username.value = session['username'] as String? ?? '';
    } else {
      username.value = '';
    }

    final house = await _db.getSelectedHouse();
    selectedHouse.value = house ?? '';
  }

  String getAvatarLetter() =>
      username.value.isNotEmpty ? username.value[0].toUpperCase() : '?';
}
