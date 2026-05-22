import 'package:get/get.dart';
import '../models/spell_model.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class SpellController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final DatabaseService _db = Get.find<DatabaseService>();

  var spells = <SpellModel>[].obs;
  var favoriteSpells = <SpellModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchSpells() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _api.fetchSpells();
      spells.value = result;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadFavorites() async {
    final result = await _db.getFavoriteSpells();
    favoriteSpells.value = result;
  }

  Future<void> toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell.spell)) {
      await _db.removeFavoriteSpell(spell.spell);
    } else {
      await _db.addFavoriteSpell(spell);
    }
    await loadFavorites();
  }

  bool isFavorite(String spellName) {
    return favoriteSpells.any((s) => s.spell == spellName);
  }
}
