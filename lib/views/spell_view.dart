import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';

class SpellView extends StatelessWidget {
  const SpellView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController controller = Get.find<SpellController>();
    controller.fetchSpells();
    controller.loadFavorites();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Spells'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorites',
            onPressed: () => Get.toNamed('/favorites'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/favorites'),
        child: const Icon(Icons.favorite),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                controller.errorMessage.value,
                style: const TextStyle(color: Colors.red, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.spells.length,
          itemBuilder: (context, index) {
            final spell = controller.spells[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(
                  spell.spell,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(spell.use),
                trailing: Obx(() => IconButton(
                  icon: Icon(
                    controller.isFavorite(spell.spell)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: controller.isFavorite(spell.spell)
                        ? Colors.red
                        : null,
                  ),
                  onPressed: () => controller.toggleFavorite(spell),
                )),
              ),
            );
          },
        );
      }),
    );
  }
}
