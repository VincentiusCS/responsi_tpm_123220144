import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/house_controller.dart';

class HouseView extends StatelessWidget {
  const HouseView({super.key});

  @override
  Widget build(BuildContext context) {
    final HouseController controller = Get.find<HouseController>();
    controller.fetchHouses();
    controller.loadSelectedHouse();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Houses'),
        centerTitle: true,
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
          itemCount: controller.houses.length,
          itemBuilder: (context, index) {
            final house = controller.houses[index];
            final isSelected = controller.selectedHouse.value == house.house;

            return GestureDetector(
              onTap: () => controller.selectHouse(house.house),
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(
                    color: isSelected ? Colors.amber : Colors.transparent,
                    width: 2,
                  ),
                ),
                color: isSelected ? Colors.amber.withOpacity(0.1) : null,
                child: ListTile(
                  leading: Text(
                    house.emoji,
                    style: const TextStyle(fontSize: 32),
                  ),
                  title: Text(
                    house.house,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('Founded by ${house.founder}'),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle, color: Colors.amber)
                      : null,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
