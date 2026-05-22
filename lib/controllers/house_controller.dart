import 'package:get/get.dart';
import '../models/house_model.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class HouseController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final DatabaseService _db = Get.find<DatabaseService>();

  var houses = <HouseModel>[].obs;
  var selectedHouse = ''.obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchHouses() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _api.fetchHouses();
      houses.value = result;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> selectHouse(String houseName) async {
    await _db.saveSelectedHouse(houseName);
    selectedHouse.value = houseName;
  }

  Future<void> loadSelectedHouse() async {
    final result = await _db.getSelectedHouse();
    selectedHouse.value = result ?? '';
  }
}
