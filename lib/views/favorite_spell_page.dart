import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';

class FavoriteSpellPage extends StatelessWidget {
  const FavoriteSpellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController controller = Get.find<SpellController>();
    controller.loadFavorites();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Spells'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.favoriteSpells.isEmpty) {
          return const Center(
            child: Text(
              'No favorite spells yet.',
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.favoriteSpells.length,
          itemBuilder: (context, index) {
            final spell = controller.favoriteSpells[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(
                  spell.spell,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(spell.use),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  tooltip: 'Remove from favorites',
                  onPressed: () => controller.toggleFavorite(spell),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
