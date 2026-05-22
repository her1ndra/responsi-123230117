import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/house_controller.dart';
import '../models/house_model.dart';

class HouseView extends StatelessWidget {
  const HouseView({super.key});

  @override
  Widget build(BuildContext context) {
    final HouseController controller = Get.find<HouseController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Houses'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: Color(0xFF1A237E)));
        }
        if (controller.error.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text(controller.error.value),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.fetchHouses,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.houses.length,
          itemBuilder: (context, index) {
            final house = controller.houses[index];
            return _HouseItem(house: house, controller: controller);
          },
        );
      }),
    );
  }
}

class _HouseItem extends StatelessWidget {
  final HouseModel house;
  final HouseController controller;

  const _HouseItem({required this.house, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedHouse.value == house.house;
      return ListTile(
        leading: Text(house.emoji, style: const TextStyle(fontSize: 28)),
        title: Text(
          house.house,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: isSelected ? const Color(0xFF1A237E) : Colors.black87,
          ),
        ),
        subtitle: Text(
          house.founder,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        trailing: Checkbox(
          value: isSelected,
          activeColor: const Color(0xFF1A237E),
          onChanged: (_) => controller.selectHouse(house.house),
        ),
        onTap: () => controller.selectHouse(house.house),
      );
    });
  }
}
