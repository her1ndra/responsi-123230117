import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/spell_controller.dart';
import '../routes/app_routes.dart';
import '../models/spell_model.dart';

class SpellView extends StatelessWidget {
  const SpellView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController controller = Get.find<SpellController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells Gallery'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 2,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.favoriteSpells),
        backgroundColor: const Color(0xFF1A237E),
        tooltip: 'Favorite Spells',
        child: const Icon(Icons.favorite, color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF1A237E)),
          );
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
                  onPressed: controller.fetchSpells,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.spells.length,
          itemBuilder: (context, index) {
            final spell = controller.spells[index];
            return _SpellListItem(spell: spell, controller: controller);
          },
        );
      }),
    );
  }
}

class _SpellListItem extends StatelessWidget {
  final SpellModel spell;
  final SpellController controller;

  const _SpellListItem({required this.spell, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      controller.favorites.length;
      final isFav = controller.isFavorite(spell);

      return ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(4),
          ),
          child: spell.image.isNotEmpty
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: spell.image,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Icon(Icons.auto_fix_high, color: Colors.grey),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.auto_fix_high, color: Colors.grey),
                  ),
                )
              : const Icon(Icons.auto_fix_high, color: Colors.grey),
        ),
        title: Text(
          spell.spell,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text(
          spell.use,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        trailing: IconButton(
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? Colors.red : Colors.grey,
          ),
          onPressed: () => controller.toggleFavorite(spell),
        ),
      );
    });
  }
}
